//! What a page calls: `hatch` once, and `fly` at each frame with the time. `fly` calls the page's `mark` for each bird at
//! each tick.

use crate::{Arrow, Bird, Flock, Sky};

#[link(wasm_import_module = "page")]
unsafe extern "C" {
    safe fn mark(bird: usize, x: f32, y: f32, radius: f32);
}

#[unsafe(no_mangle)]
extern "C" fn hatch(seed: u32, width: f32, height: f32) -> Box<Sky> {
    Box::new(Sky::new(Flock::hatch(seed, Arrow { x: width, y: height })))
}

/// `now` is in milliseconds since the page began, as a display's frame gives it.
#[unsafe(no_mangle)]
#[expect(clippy::cast_possible_truncation, clippy::cast_sign_loss, reason = "a page's time is not negative")]
extern "C" fn fly(sky: &mut Sky, now: f64, width: f32, height: f32) {
    for flock in sky.until((now * 1e6) as u64, Arrow { x: width, y: height }) {
        for (bird, Bird { at, radius, .. }) in flock.into_iter().enumerate() {
            mark(bird, at.x, at.y, radius);
        }
    }
}
