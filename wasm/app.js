import createModule from "./frame.js";

const WIDTH = 320;
const HEIGHT = 200;

async function main() {
  const Module = await createModule();

  const fbPtr = Module._get_framebuffer();
  const palPtr = Module._get_palette();

  const mem8 = Module.HEAPU8;
  const framebuffer = mem8.subarray(fbPtr, fbPtr + WIDTH * HEIGHT);
  const palette_vga = mem8.subarray(palPtr, palPtr + 256 * 3);

  Module._init();
  const palette = new Uint8Array(256 * 3);
  for (let i = 0; i < 256; i++) {
    palette[i * 3 + 0] = Math.round(palette_vga[i * 3 + 0] * 255 / 63);
    palette[i * 3 + 1] = Math.round(palette_vga[i * 3 + 1] * 255 / 63);
    palette[i * 3 + 2] = Math.round(palette_vga[i * 3 + 2] * 255 / 63);
  }


  const canvas = document.getElementById("screen");
  const ctx = canvas.getContext("2d");
  const imageData = ctx.createImageData(WIDTH, HEIGHT);
  const buf = imageData.data;

  function render() {
    Module._tick();

    for (let i = 0; i < framebuffer.length; i++) {
      const c = framebuffer[i] * 3;
      buf[i * 4 + 0] = palette[c + 0];
      buf[i * 4 + 1] = palette[c + 1];
      buf[i * 4 + 2] = palette[c + 2];
      buf[i * 4 + 3] = 255;
    }

    ctx.putImageData(imageData, 0, 0);
    requestAnimationFrame(render);
  }

  render();

  // Scale canvas to fit window with nearest-neighbor
  function resize() {
    const scaleX = (window.innerWidth - 20) / WIDTH;
    const scaleY = (window.innerHeight - 20) / HEIGHT;
    const scale = Math.min(scaleX, scaleY);

    canvas.style.width = WIDTH * scale + "px";
    canvas.style.height = HEIGHT * scale + "px";
  }

  window.addEventListener("resize", resize);
  resize();
}

main();
