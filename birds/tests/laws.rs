//! The laws of the flock, over a few seeds and a phone's ground and a wide one.

use birds::{Air, Arrow, BIRDS, Bird, Flock, MOST, Pen, Sky, Stroke, TOP_SPEED, TOP_TURN};
use clocked::wiring::Wire;
use clocked::{Fixed, Runner, laws};

const SECOND: u64 = 1_000_000_000;
const GROUNDS: [Arrow; 2] = [Arrow { x: 390.0, y: 844.0 }, Arrow { x: 1280.0, y: 800.0 }];
/// Rounding, in a sum of `f32`s of a ground's size.
const ROUNDING: f32 = 1e-3;

fn flights() -> impl Iterator<Item = (u32, Arrow)> {
    (0..8).flat_map(|seed| GROUNDS.map(|ground| (seed, ground)))
}

/// What a display of `hertz` shows in `seconds`.
fn shown(hertz: u64, seconds: u64, seed: u32, ground: Arrow) -> Vec<[Stroke; BIRDS]> {
    let mut sky = Sky::new(Flock::hatch(seed, ground));
    (1..=hertz * seconds).flat_map(|frame| sky.until(frame * SECOND / hertz, ground).collect::<Vec<_>>()).collect()
}

/// The farthest that a bird flew from one tick to the next, without those that left at one side and are in at the other.
fn flown(before: &[Stroke; BIRDS], after: &[Stroke; BIRDS]) -> f32 {
    let far = |(a, b): (&Stroke, &Stroke)| Some((b.bird.at - a.bird.at).length()).filter(|&far| far < 100.0);
    before.iter().zip(after).filter_map(far).fold(0.0, f32::max)
}

#[test]
fn a_seed_is_one_flight() {
    for (seed, ground) in flights() {
        let make = || Flock::hatch(seed, ground);
        laws::replay_is_exact(make, |_| (), &laws::recorded(make(), |_| (), &[ground; 600]));
        laws::blocks_join(make, |_| (), &[ground; 600], &[1, 0, 6, 100]);
    }
    assert_ne!(shown(60, 1, 1, GROUNDS[0]), shown(60, 1, 2, GROUNDS[0]));
}

#[test]
fn the_ground_is_seen_a_tick_later() {
    let make = || Flock::hatch(7, GROUNDS[0]);
    laws::delay_is_as_described(make, &[GROUNDS[0]; 9], 4, Wire::Input, Arrow::default());
}

#[test]
fn every_display_shows_the_same_strokes() {
    let frames = [60, 75, 90, 120, 144].map(|hertz| SECOND / hertz);
    laws::fixed_step_ignores_the_split(|| Fixed::new(Runner::new(Air), MOST), &frames);
    for (seed, ground) in flights() {
        let strokes = shown(60, 20, seed, ground);
        assert_eq!(strokes.len(), 1_200);
        for hertz in [50, 75, 90, 120, 144] {
            assert!(shown(hertz, 20, seed, ground) == strokes, "seed {seed} at {hertz} Hz");
        }
    }
}

#[test]
fn a_page_hidden_for_an_hour_does_not_jump() {
    for (seed, ground) in flights() {
        let mut sky = Sky::new(Flock::hatch(seed, ground));
        let mut strokes: Vec<_> =
            (1..=600).flat_map(|frame| sky.until(frame * SECOND / 60, ground).collect::<Vec<_>>()).collect();
        let back: Vec<_> = sky.until(3_600 * SECOND, ground).collect();
        assert_eq!(back.len(), MOST.get());
        strokes.extend(back);
        assert!(strokes == shown(60, 11, seed, ground)[..strokes.len()], "it goes on where it was");
    }
}

#[test]
fn no_bird_turns_harder_or_flies_faster_than_it_can() {
    for (seed, ground) in flights() {
        for [before, after] in shown(60, 60, seed, ground).array_windows() {
            assert!(flown(before, after) <= TOP_SPEED + ROUNDING);
            for (a, b) in before.iter().zip(after) {
                let (a, b) = (a.bird, b.bird);
                assert!(b.going.length() <= TOP_SPEED + ROUNDING, "seed {seed}: {b:?}");
                assert!((b.going - a.going).length() <= TOP_TURN + ROUNDING, "seed {seed}: {a:?} then {b:?}");
            }
        }
    }
}

/// An outline as a chain of points.
#[derive(Default)]
struct Outline(Vec<Arrow>);

impl Outline {
    fn area(&self) -> f32 {
        let next = self.0.iter().cycle().skip(1);
        self.0.iter().zip(next).map(|(a, b)| a.y * b.x - a.x * b.y).sum::<f32>() / 2.0
    }
}

impl Pen for Outline {
    fn arc(&mut self, center: Arrow, radius: f32, from: f32, to: f32, _: bool) {
        self.0.extend(parts().map(|part| {
            let (y, x) = (from + (to - from) * part).sin_cos();
            center + Arrow { x, y } * radius
        }));
    }
    fn curve(&mut self, corner: Arrow, to: Arrow) {
        let from = *self.0.last().unwrap();
        self.0.extend(parts().map(|part| {
            let rest = 1.0 - part;
            from * (rest * rest) + corner * (2.0 * rest * part) + to * (part * part)
        }));
    }
}

fn parts() -> impl Iterator<Item = f32> {
    (0..=32_u8).map(|n| f32::from(n) / 32.0)
}

#[test]
fn a_stroke_begins_where_the_last_one_ended() {
    for (seed, ground) in flights() {
        for [before, after] in shown(60, 60, seed, ground).array_windows() {
            for (a, b) in before.iter().zip(after) {
                let ([_, ended], [begins, _]) = (a.fronts(), b.fronts());
                assert_eq!(ended.way, begins.way);
                let gap = (begins.at - ended.at).length();
                assert!(!(ROUNDING..100.0).contains(&gap), "seed {seed}: {a:?} then {b:?}");
            }
        }
    }
}

#[test]
fn a_stroke_paints_its_path_once() {
    for (seed, ground) in flights() {
        for stroke in shown(60, 60, seed, ground).iter().flatten() {
            let mut outline = Outline::default();
            let bird = Bird { at: Arrow::default(), ..stroke.bird };
            Stroke { bird, ..*stroke }.outline(0.0, &mut outline);
            let path = (bird.going.length() + stroke.onward.length()) / 2.0;
            assert!((outline.area() - 2.0 * bird.radius * path).abs() < 0.1, "seed {seed}: {stroke:?}");
        }
    }
}
