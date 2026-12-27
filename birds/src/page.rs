//! What a page calls: `hatch` once, and `fly` at each frame with the time. `fly` draws with the page's pen each stroke of
//! each tick.

use crate::{Arrow, Flock, OVER, Pen, Sky};

#[link(wasm_import_module = "pen")]
unsafe extern "C" {
    safe fn dip(bird: usize);
    safe fn arc(x: f32, y: f32, radius: f32, from: f32, to: f32, back: bool);
    safe fn curve(corner_x: f32, corner_y: f32, x: f32, y: f32);
    safe fn fill();
}

struct Canvas;

impl Pen for Canvas {
    fn arc(&mut self, center: Arrow, radius: f32, from: f32, to: f32, back: bool) {
        arc(center.x, center.y, radius, from, to, back);
    }
    fn curve(&mut self, corner: Arrow, to: Arrow) {
        curve(corner.x, corner.y, to.x, to.y);
    }
}

#[unsafe(no_mangle)]
extern "C" fn hatch(seed: u32, width: f32, height: f32) -> Box<Sky> {
    Box::new(Sky::new(Flock::hatch(seed, Arrow { x: width, y: height })))
}

/// `now` is in milliseconds since the page began, as a display's frame gives it. `pixel` is the size of the screen's own.
#[unsafe(no_mangle)]
#[expect(clippy::cast_possible_truncation, clippy::cast_sign_loss, reason = "a page's time is not negative")]
extern "C" fn fly(sky: &mut Sky, now: f64, width: f32, height: f32, pixel: f32) {
    for strokes in sky.until((now * 1e6) as u64, Arrow { x: width, y: height }) {
        for (bird, stroke) in strokes.iter().enumerate() {
            dip(bird);
            stroke.outline(OVER * pixel, &mut Canvas);
            fill();
        }
    }
}
