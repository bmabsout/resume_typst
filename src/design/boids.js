// Thirty birds that fly as a flock behind the cards. The canvas is never
// cleared, so each leaves its path on the ground.
const top_speed = 3, force = 0.05, near = 50, close = 25;
const add = (a, b) => [a[0] + b[0], a[1] + b[1]], sub = (a, b) => [a[0] - b[0], a[1] - b[1]];
const scale = (a, s) => [a[0] * s, a[1] * s], size = a => Math.hypot(...a);
const sum = all => all.reduce(add, [0, 0]);
const limit = (a, most) => size(a) > most ? scale(a, most / size(a)) : a;

const canvas = document.body.appendChild(document.createElement("canvas")), pen = canvas.getContext("2d");
const fit = () => {
  canvas.width = innerWidth * devicePixelRatio;
  canvas.height = innerHeight * devicePixelRatio;
  pen.scale(devicePixelRatio, devicePixelRatio);
};

const styles = getComputedStyle(document.documentElement);
const colors = ["--bird-1", "--bird-2", "--bird-3"].map(name => styles.getPropertyValue(name));
const hatch = (_, i) => ({
  at: [innerWidth / 2, innerHeight / 2],
  going: [Math.random() * 2 - 1, Math.random() * 2 - 1],
  radius: 2 + 3 * Math.random() * Math.random(),
  color: colors[i % colors.length],
});

// Turn from the going to a direction, no harder than a bird can.
const turn = (bird, direction) => size(direction) === 0 ? [0, 0]
  : limit(sub(scale(direction, top_speed / size(direction)), bird.going), force);
const wrap = (x, r, most) => x < -r ? most + r : x > most + r ? -r : x;

const step = flock => flock.map(bird => {
  const others = flock.filter(other => other !== bird).map(other => ({ ...other, away: sub(bird.at, other.at) }));
  const neighbors = others.filter(other => size(other.away) < near);
  const apart = sum(neighbors.filter(other => size(other.away) < close)
    .map(other => scale(other.away, other.radius / (size(other.away) ** 2 || 1))));
  const along = sum(neighbors.map(other => other.going));
  const together = scale(sum(neighbors.map(other => other.away)), -1);
  const going = limit(sum([bird.going, scale(turn(bird, apart), 1.5), turn(bird, along), turn(bird, together)]), top_speed);
  const [x, y] = add(bird.at, going);
  return { ...bird, going, at: [wrap(x, bird.radius, innerWidth), wrap(y, bird.radius, innerHeight)] };
});

const draw = flock => flock.forEach(({ at, radius, color }) => {
  pen.fillStyle = color;
  pen.beginPath();
  pen.arc(...at, radius, 0, 2 * Math.PI);
  pen.fill();
});

const fly = (flock, last) => requestAnimationFrame(now => {
  if (now - last < 15) return fly(flock, last);
  draw(flock);
  fly(step(flock), now);
});

if (!matchMedia("(prefers-reduced-motion: reduce)").matches) {
  fit();
  addEventListener("resize", () => { if (innerWidth * devicePixelRatio > canvas.width || innerHeight * devicePixelRatio > canvas.height) fit(); });
  fly(Array.from({ length: 30 }, hatch), 0);
}
