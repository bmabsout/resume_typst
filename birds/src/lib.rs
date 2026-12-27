//! Thirty birds that fly as a flock. The flock is a machine on a clock of its own, [`Air`], so it flies as fast on every
//! display; its state is where the birds were a tick ago. A [`Sky`] is the flock run by the time of a page.

#[cfg(target_arch = "wasm32")]
mod page;

use std::f32::consts::FRAC_PI_2;
use std::num::NonZeroUsize;
use std::ops::{Add, Mul, Sub};

use clocked::wiring::Answers;
use clocked::{Clock, Delay, Fixed, Machine, Periodic, Prev, Runner, Tick, Wiring};

pub const BIRDS: usize = 30;
/// The farthest that a bird flies in a tick, in pixels.
pub const TOP_SPEED: f32 = 3.0;
/// The most that a tick changes a bird's flight: its three wishes, each no stronger than `WISH`.
pub const TOP_TURN: f32 = WISH * (APART + 1.0 + 1.0);
const WISH: f32 = 0.05;
/// How much the wish to be apart counts, where the two others count 1.
const APART: f32 = 1.5;
/// How far a bird sees another, and how far it keeps from it.
const NEAR: f32 = 50.0;
const CLOSE: f32 = 25.0;
/// How much of a screen's pixel a stroke goes over the next one. Two soft edges that only meet let the ground through, by 15%
/// of the ink where a bird paints with 60% of its color. With this much over, it is 6%, the least there is.
pub const OVER: f32 = 0.15;
/// The most ticks that one frame shows, a tenth of a second. A page that was hidden drops the rest.
pub const MOST: NonZeroUsize = NonZeroUsize::new(6).unwrap();

/// What a bird paints in a tick: the ground that it newly covers, from its front a tick ago to its front now. The next
/// stroke begins at the front where this one ends, so a path has one tone, and only a later visit paints over it.
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct Stroke {
    /// The bird a tick ago.
    pub bird: Bird,
    /// The way it goes now.
    pub onward: Arrow,
}

/// The half of a bird's round that faces the way it goes.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Front {
    pub at: Arrow,
    pub way: Arrow,
}

/// What draws an outline: a page's canvas, or a test that measures it.
pub trait Pen {
    fn arc(&mut self, center: Arrow, radius: f32, from: f32, to: f32, back: bool);
    fn curve(&mut self, corner: Arrow, to: Arrow);
}

impl Stroke {
    /// A path bends at each place where a bird was, and its fronts are halfway between those places: a quadratic B-spline.
    #[must_use]
    pub fn fronts(&self) -> [Front; 2] {
        let Self { bird: Bird { at, going, .. }, onward } = *self;
        [Front { at: at - going * 0.5, way: going }, Front { at: at + onward * 0.5, way: onward }]
    }

    /// Around the old front, along the right side, back around the new front and along the left side. The new front is `over`
    /// farther than it is, for the soft edge of the next stroke.
    pub fn outline(&self, over: f32, pen: &mut impl Pen) {
        let radius = self.bird.radius;
        let [old, mut new] = self.fronts();
        new.at = new.at + new.way * (over / new.way.length());
        let [before, now] = [old.way.right(), new.way.right()];
        let corner = (before + now) * (radius / (1.0 + before.x * now.x + before.y * now.y));
        let [start, end] = [old.way.y.atan2(old.way.x), new.way.y.atan2(new.way.x)];
        pen.arc(old.at, radius, start - FRAC_PI_2, start + FRAC_PI_2, false);
        pen.curve(self.bird.at + corner, new.at + now * radius);
        pen.arc(new.at, radius, end + FRAC_PI_2, end - FRAC_PI_2, true);
        pen.curve(self.bird.at - corner, old.at - before * radius);
    }
}

/// The birds' own time, which no display sets.
pub struct Air;
impl Clock for Air {}
impl Periodic for Air {
    const RATE: u32 = 60;
}

/// An arrow on the ground, in pixels: a place from the ground's corner, or a way to go.
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct Arrow {
    pub x: f32,
    pub y: f32,
}

impl Add for Arrow {
    type Output = Self;
    fn add(self, other: Self) -> Self {
        Self { x: self.x + other.x, y: self.y + other.y }
    }
}
impl Sub for Arrow {
    type Output = Self;
    fn sub(self, other: Self) -> Self {
        self + other * -1.0
    }
}
impl Mul<f32> for Arrow {
    type Output = Self;
    fn mul(self, by: f32) -> Self {
        Self { x: self.x * by, y: self.y * by }
    }
}
impl std::iter::Sum for Arrow {
    fn sum<I: Iterator<Item = Self>>(all: I) -> Self {
        all.fold(Self::default(), Self::add)
    }
}

impl Arrow {
    #[must_use]
    pub fn length(self) -> f32 {
        self.x.hypot(self.y)
    }

    /// The arrow of length one to the right of this one.
    fn right(self) -> Self {
        Self { x: -self.y, y: self.x } * (1.0 / self.length())
    }

    fn at_most(self, length: f32) -> Self {
        if self.length() > length { self * (length / self.length()) } else { self }
    }
}

#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct Bird {
    pub at: Arrow,
    pub going: Arrow,
    pub radius: f32,
}

impl Bird {
    /// The turn for a wish to go `to`: towards top speed that way, and none for a wish with no direction.
    fn turn(&self, to: Arrow) -> Arrow {
        if to == Arrow::default() {
            return to;
        }
        (to * (TOP_SPEED / to.length()) - self.going).at_most(WISH)
    }

    /// The bird a tick later: apart from the close ones, along with the near ones and together with them.
    fn flies(self, flock: &[Self], ground: Arrow) -> Self {
        let near = || {
            flock
                .iter()
                .map(|other| (other, self.at - other.at))
                .filter(|(_, away)| (f32::MIN_POSITIVE..NEAR).contains(&away.length()))
        };
        let apart = near()
            .filter(|(_, away)| away.length() < CLOSE)
            .map(|(other, away)| away * (other.radius / away.length().powi(2)))
            .sum();
        let along = near().map(|(other, _)| other.going).sum();
        let together = near().map(|(_, away)| away * -1.0).sum();
        let wishes = self.turn(apart) * APART + self.turn(along) + self.turn(together);
        let going = (self.going + wishes).at_most(TOP_SPEED);
        let Arrow { x, y } = self.at + going;
        Self { at: Arrow { x: self.wrap(x, ground.x), y: self.wrap(y, ground.y) }, going, ..self }
    }

    /// Out at one side of the ground is in at the other.
    fn wrap(&self, x: f32, side: f32) -> f32 {
        if x < -self.radius {
            side + self.radius
        } else if x > side + self.radius {
            -self.radius
        } else {
            x
        }
    }
}

pub struct Flock(Prev<[Bird; BIRDS]>);

impl Flock {
    /// The birds at the middle of the ground, each going its own way from there. One seed is one flight.
    #[must_use]
    pub fn hatch(seed: u32, ground: Arrow) -> Self {
        let mut any = fractions(seed);
        Self(Prev::new(std::array::from_fn(|_| {
            let going = Arrow { x: any() * 2.0 - 1.0, y: any() * 2.0 - 1.0 };
            let radius = 2.0 + 3.0 * any() * any();
            Bird { at: ground * 0.5 - going * (radius / going.length()), going, radius }
        })))
    }
}

impl Machine for Flock {
    type Clock = Air;
    /// The size of the ground.
    type In<'t> = Arrow;
    type Out = [Stroke; BIRDS];

    fn step(&mut self, _: Tick<Air>, ground: Arrow) -> Self::Out {
        self.0.feed(|flock| {
            let next = flock.map(|bird| bird.flies(&flock, ground));
            (std::array::from_fn(|n| Stroke { bird: flock[n], onward: next[n].going }), next)
        })
    }

    fn wiring(&self) -> Wiring {
        Wiring::part::<Self>(Answers::All(Delay::After(1)))
    }
}

/// The numbers in [0, 1) that a seed gives, in order (splitmix32).
#[expect(clippy::cast_precision_loss, reason = "24 bits are an f32's own")]
fn fractions(mut seed: u32) -> impl FnMut() -> f32 {
    move || {
        seed = seed.wrapping_add(0x9e37_79b9);
        let mixed = (seed ^ (seed >> 16)).wrapping_mul(0x21f0_aaad);
        let mixed = (mixed ^ (mixed >> 15)).wrapping_mul(0x735a_2d97);
        ((mixed ^ (mixed >> 15)) >> 8) as f32 / 16_777_216.0
    }
}

/// A flock and how much of a page's time it has flown.
pub struct Sky {
    flock: Flock,
    air: Fixed<Air>,
    /// The page's time that it has flown, in nanoseconds.
    flown: u64,
}

impl Sky {
    #[must_use]
    pub const fn new(flock: Flock) -> Self {
        Self { flock, air: Fixed::new(Runner::new(Air), MOST), flown: 0 }
    }

    /// What the flock paints at each tick up to `now`, in nanoseconds since the page began. A picture is the sum of all of them, so it
    /// is the same however often a display asks.
    pub fn until(&mut self, now: u64, ground: Arrow) -> impl Iterator<Item = [Stroke; BIRDS]> {
        let elapsed = now.saturating_sub(self.flown);
        self.flown += elapsed;
        self.air.advance(elapsed).ticks.into_iter().map(move |tick| self.flock.step(tick, ground))
    }
}
