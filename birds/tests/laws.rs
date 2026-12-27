//! The laws of the flock, over a few seeds and a phone's ground and a wide one.

use birds::{Air, Arrow, BIRDS, Bird, Flock, MOST, Sky, TOP_SPEED, TOP_TURN};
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
fn shown(hertz: u64, seconds: u64, seed: u32, ground: Arrow) -> Vec<[Bird; BIRDS]> {
    let mut sky = Sky::new(Flock::hatch(seed, ground));
    (1..=hertz * seconds).flat_map(|frame| sky.until(frame * SECOND / hertz, ground).collect::<Vec<_>>()).collect()
}

/// The farthest that a bird flew from one tick to the next, without those that left at one side and are in at the other.
fn flown(before: &[Bird; BIRDS], after: &[Bird; BIRDS]) -> f32 {
    let far = |(a, b): (&Bird, &Bird)| Some((b.at - a.at).length()).filter(|&far| far < 100.0);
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
fn every_display_shows_the_same_marks() {
    let frames = [60, 75, 90, 120, 144].map(|hertz| SECOND / hertz);
    laws::fixed_step_ignores_the_split(|| Fixed::new(Runner::new(Air), MOST), &frames);
    for (seed, ground) in flights() {
        let marks = shown(60, 20, seed, ground);
        assert_eq!(marks.len(), 1_200);
        for hertz in [50, 75, 90, 120, 144] {
            assert!(shown(hertz, 20, seed, ground) == marks, "seed {seed} at {hertz} Hz");
        }
    }
}

#[test]
fn a_page_hidden_for_an_hour_does_not_jump() {
    for (seed, ground) in flights() {
        let mut sky = Sky::new(Flock::hatch(seed, ground));
        let mut marks: Vec<_> =
            (1..=600).flat_map(|frame| sky.until(frame * SECOND / 60, ground).collect::<Vec<_>>()).collect();
        let back: Vec<_> = sky.until(3_600 * SECOND, ground).collect();
        assert_eq!(back.len(), MOST.get());
        marks.extend(back);
        assert!(marks == shown(60, 11, seed, ground)[..marks.len()], "it goes on where it was");
    }
}

#[test]
fn no_bird_turns_harder_or_flies_faster_than_it_can() {
    for (seed, ground) in flights() {
        for [before, after] in shown(60, 60, seed, ground).array_windows() {
            assert!(flown(before, after) <= TOP_SPEED + ROUNDING);
            for (a, b) in before.iter().zip(after) {
                assert!(b.going.length() <= TOP_SPEED + ROUNDING, "seed {seed}: {b:?}");
                assert!((b.going - a.going).length() <= TOP_TURN + ROUNDING, "seed {seed}: {a:?} then {b:?}");
            }
        }
    }
}
