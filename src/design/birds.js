// The flock behind the cards. The machine in birds.wasm computes where the birds are at each tick of its own clock, and
// this script paints them. The canvas is never cleared, so each bird leaves its path. If the machine does not load, the
// page has no birds.
const canvas = document.createElement("canvas"), pen = canvas.getContext("2d");
const styles = getComputedStyle(document.documentElement);
const colors = ["--bird-1", "--bird-2", "--bird-3"].map(name => styles.getPropertyValue(name));

const mark = (bird, x, y, radius) => {
  pen.fillStyle = colors[bird % colors.length];
  pen.beginPath();
  pen.arc(x, y, radius, 0, 2 * Math.PI);
  pen.fill();
};

// The canvas grows with the window and keeps its picture.
const fit = () => {
  const width = Math.max(canvas.width, Math.ceil(innerWidth * devicePixelRatio));
  const height = Math.max(canvas.height, Math.ceil(innerHeight * devicePixelRatio));
  if (width === canvas.width && height === canvas.height) return;
  const picture = canvas.cloneNode();
  picture.getContext("2d").drawImage(canvas, 0, 0);
  Object.assign(canvas, { width, height });
  Object.assign(canvas.style, { width: `${width / devicePixelRatio}px`, height: `${height / devicePixelRatio}px` });
  pen.drawImage(picture, 0, 0);
  pen.scale(devicePixelRatio, devicePixelRatio);
};

const start = ({ instance: { exports: { hatch, fly } } }) => {
  document.body.append(canvas);
  const sky = hatch(Math.random() * 2 ** 32, innerWidth, innerHeight);
  const frame = now => {
    fit();
    fly(sky, now, innerWidth, innerHeight);
    requestAnimationFrame(frame);
  };
  requestAnimationFrame(frame);
};

if (!matchMedia("(prefers-reduced-motion: reduce)").matches)
  WebAssembly.instantiateStreaming(fetch("birds.wasm"), { page: { mark } }).then(start, () => {});
