import { spawn } from "node:child_process";
import fs from "node:fs";
import path from "node:path";
import { pathToFileURL } from "node:url";

const CHROME = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome";
const WORK = path.resolve("brag-output/work");
const HTML_URL = pathToFileURL(path.join(WORK, "video.html")).href;
const AUDIO = path.join(WORK, "audio.wav");
const OUT_MP4 = path.resolve("brag-output/brag.mp4");
const FPS = 30;
const DURATION = 20.0;
const TOTAL_FRAMES = Math.round(DURATION * FPS); // 600
const MODE = process.argv[2] || "stills"; // "stills" | "render"

class PipeCDP {
  constructor(proc) {
    this.proc = proc;
    this.tx = proc.stdio[3];
    this.rx = proc.stdio[4];
    this.nextId = 1;
    this.pending = new Map();
    this.buf = "";

    this.rx.on("data", (chunk) => {
      this.buf += chunk.toString("utf8");
      let idx;
      while ((idx = this.buf.indexOf("\0")) !== -1) {
        const msgStr = this.buf.slice(0, idx);
        this.buf = this.buf.slice(idx + 1);
        if (!msgStr) continue;
        const msg = JSON.parse(msgStr);
        if (msg.id && this.pending.has(msg.id)) {
          const { resolve, reject } = this.pending.get(msg.id);
          this.pending.delete(msg.id);
          if (msg.error) reject(new Error(JSON.stringify(msg.error)));
          else resolve(msg.result);
        }
      }
    });
  }

  send(method, params = {}, sessionId = undefined) {
    const id = this.nextId++;
    const payload = { id, method, params };
    if (sessionId) payload.sessionId = sessionId;
    return new Promise((resolve, reject) => {
      this.pending.set(id, { resolve, reject });
      this.tx.write(JSON.stringify(payload) + "\0");
    });
  }
}

async function main() {
  const profDir = "/tmp/chrome_brag_pipe";
  fs.rmSync(profDir, { recursive: true, force: true });
  fs.mkdirSync(profDir, { recursive: true });

  const chrome = spawn(
    CHROME,
    [
      "--headless=new",
      "--no-sandbox",
      "--disable-gpu",
      "--hide-scrollbars",
      "--disable-dev-shm-usage",
      "--force-device-scale-factor=1",
      "--window-size=1920,1080",
      `--user-data-dir=${profDir}`,
      "--remote-debugging-pipe",
      "about:blank",
    ],
    { stdio: ["ignore", "ignore", "ignore", "pipe", "pipe"] }
  );

  const cdp = new PipeCDP(chrome);

  try {
    const { targetInfos } = await cdp.send("Target.getTargets");
    let page = targetInfos.find((t) => t.type === "page");
    if (!page) {
      const { targetId } = await cdp.send("Target.createTarget", { url: "about:blank" });
      page = { targetId };
    }
    const { sessionId } = await cdp.send("Target.attachToTarget", {
      targetId: page.targetId,
      flatten: true,
    });

    await cdp.send("Page.enable", {}, sessionId);
    await cdp.send("Emulation.setDeviceMetricsOverride", {
      width: 1920,
      height: 1080,
      deviceScaleFactor: 1,
      mobile: false,
    }, sessionId);

    await cdp.send("Page.navigate", { url: HTML_URL }, sessionId);
    await new Promise((r) => setTimeout(r, 900));

    // Wait for fonts and images
    await cdp.send("Runtime.evaluate", {
      expression: "document.fonts.ready.then(() => Promise.all([...document.images].map(i => i.complete ? null : new Promise(r => i.onload = i.onerror = r))))",
      awaitPromise: true,
    }, sessionId);

    if (MODE === "stills") {
      const stillsDir = path.join(WORK, "stills");
      fs.mkdirSync(stillsDir, { recursive: true });
      // Sample every scene settled + transition dips
      const times = [1.5, 3.0, 4.4, 5.4, 6.4, 9.5, 13.4, 16.5, 18.8];
      for (const t of times) {
        await cdp.send("Runtime.evaluate", {
          expression: `window.renderFrame(${t});`,
        }, sessionId);
        const { data } = await cdp.send("Page.captureScreenshot", {
          format: "jpeg",
          quality: 90,
        }, sessionId);
        const file = path.join(stillsDir, `still_${t.toFixed(1).replace(".", "_")}s.jpg`);
        fs.writeFileSync(file, Buffer.from(data, "base64"));
        console.log("Captured", file);
      }
      return;
    }

    // Full 600-frame render piped straight into ffmpeg (exact RGB->yuv420p, zero frame drops!)
    const ff = spawn(
      "ffmpeg",
      [
        "-y",
        "-f", "image2pipe",
        "-vcodec", "mjpeg",
        "-framerate", String(FPS),
        "-i", "pipe:0",
        "-i", AUDIO,
        "-c:v", "libx264",
        "-preset", "medium",
        "-crf", "17",
        "-pix_fmt", "yuv420p",
        "-r", String(FPS),
        "-c:a", "aac",
        "-b:a", "192k",
        "-ar", "48000",
        "-shortest",
        "-movflags", "+faststart",
        OUT_MP4,
      ],
      { stdio: ["pipe", "ignore", "pipe"] }
    );

    ff.stderr.on("data", () => {}); // drain stderr buffer so ffmpeg never blocks
    const ffDone = new Promise((resolve, reject) => {
      ff.on("close", (code) => {
        if (code === 0) resolve();
        else reject(new Error(`ffmpeg exited with code ${code}`));
      });
    });

    const t0 = Date.now();
    for (let f = 0; f < TOTAL_FRAMES; f++) {
      const t = f / FPS;
      await cdp.send("Runtime.evaluate", {
        expression: `window.renderFrame(${t.toFixed(5)});`,
      }, sessionId);
      const { data } = await cdp.send("Page.captureScreenshot", {
        format: "jpeg",
        quality: 95,
      }, sessionId);
      const buf = Buffer.from(data, "base64");
      if (!ff.stdin.write(buf)) {
        await new Promise((r) => ff.stdin.once("drain", r));
      }
      if ((f + 1) % 60 === 0 || f === TOTAL_FRAMES - 1) {
        const el = ((Date.now() - t0) / 1000).toFixed(1);
        console.log(`Frame ${f + 1}/${TOTAL_FRAMES} (${el}s)`);
      }
    }
    ff.stdin.end();
    await ffDone;
    console.log("Rendered:", OUT_MP4);
  } finally {
    chrome.kill();
    await new Promise((r) => setTimeout(r, 250));
    try {
      fs.rmSync(profDir, { recursive: true, force: true });
    } catch (_) {}
  }
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
