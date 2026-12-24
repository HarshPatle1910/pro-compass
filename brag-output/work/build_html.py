import base64
from pathlib import Path

ROOT = Path("/Users/harsh/Documents/Harsh P/Projects/Digital Compass/pro_compass")
icon_b64 = base64.b64encode((ROOT / "store_assets/app_icon_512x512.png").read_bytes()).decode("ascii")
ICON_URI = f"data:image/png;base64,{icon_b64}"

HTML = f"""<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<style>
* {{ box-sizing: border-box; margin: 0; padding: 0; }}
html, body {{
  width: 1920px;
  height: 1080px;
  overflow: hidden;
  background: #080B18;
  font-family: 'Roboto', -apple-system, BlinkMacSystemFont, 'SF Pro Display', 'Noto Sans', sans-serif;
  color: #FFFFFF;
  -webkit-font-smoothing: antialiased;
}}
#stage {{
  position: relative;
  width: 1920px;
  height: 1080px;
  background: radial-gradient(circle at 50% 45%, #132240 0%, #0C1022 54%, #060914 100%);
  overflow: hidden;
}}
.bg-grid {{
  position: absolute;
  inset: -60px;
  background-image:
    linear-gradient(rgba(0,188,212,0.055) 1px, transparent 1px),
    linear-gradient(90deg, rgba(0,188,212,0.055) 1px, transparent 1px);
  background-size: 64px 64px;
  mask-image: radial-gradient(circle at 50% 50%, black 20%, transparent 78%);
  pointer-events: none;
}}
.scene {{
  position: absolute;
  inset: 0;
  display: none;
  align-items: center;
  justify-content: center;
}}
.dip {{
  position: absolute;
  inset: 0;
  background: #070A16;
  opacity: 0;
  pointer-events: none;
  z-index: 50;
}}
.cyan {{ color: #00BCD4; }}
.green {{ color: #4CAF50; }}

/* Shared phone bezel */
.phone {{
  width: 468px;
  height: 896px;
  border-radius: 52px;
  background: #1A2038;
  padding: 12px;
  box-shadow:
    0 34px 90px rgba(0,0,0,0.72),
    0 0 0 2px rgba(255,255,255,0.12),
    0 0 60px rgba(0,188,212,0.16);
  position: relative;
  flex-shrink: 0;
}}
.phone-screen {{
  width: 100%;
  height: 100%;
  border-radius: 42px;
  background: #111123;
  overflow: hidden;
  display: flex;
  flex-direction: column;
  position: relative;
}}
.p-status {{
  height: 40px;
  padding: 0 26px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 14px;
  font-weight: 600;
  background: #111123;
  flex-shrink: 0;
}}
.p-hole {{
  width: 16px;
  height: 16px;
  border-radius: 50%;
  background: #060812;
  border: 1.5px solid #232A45;
}}
.p-appbar {{
  height: 60px;
  padding: 0 20px;
  display: flex;
  align-items: center;
  background: #111123;
  gap: 18px;
  font-size: 22px;
  font-weight: 500;
  flex-shrink: 0;
}}
.p-nav {{
  height: 76px;
  background: #0D0D1F;
  border-top: 1px solid rgba(0,188,212,0.12);
  display: flex;
  align-items: center;
  flex-shrink: 0;
}}
.p-nav-item {{
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: #6B6B80;
  position: relative;
  height: 100%;
  justify-content: center;
}}
.p-nav-item.active {{ color: #00BCD4; font-weight: 600; }}
.p-nav-ind {{
  position: absolute;
  top: 0;
  width: 44px;
  height: 3.5px;
  border-radius: 2px;
  background: #00BCD4;
}}

/* Scene 1: Hook */
.hook-wrap {{
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  text-align: center;
  position: relative;
}}
.radar-ring {{
  position: absolute;
  border-radius: 50%;
  border: 1.5px solid rgba(0,188,212,0.38);
  pointer-events: none;
}}
.hook-icon {{
  width: 220px;
  height: 220px;
  border-radius: 48px;
  overflow: hidden;
  border: 2px solid rgba(0,188,212,0.45);
  box-shadow: 0 28px 70px rgba(0,0,0,0.72), 0 0 60px rgba(0,188,212,0.22);
  position: relative;
  z-index: 2;
  background: #080E1E;
  display: flex;
  align-items: center;
  justify-content: center;
}}
.hook-title {{
  font-size: 92px;
  font-weight: 800;
  letter-spacing: -1.6px;
  line-height: 1.06;
  margin-top: 44px;
  position: relative;
  z-index: 2;
}}
.hook-sub {{
  font-size: 32px;
  color: #A8B0CE;
  margin-top: 16px;
  font-weight: 400;
  letter-spacing: 0.4px;
  position: relative;
  z-index: 2;
}}

/* Scene 2: Compass Modes */
.split {{
  width: 1660px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 96px;
}}
.copy-col {{
  flex: 1;
}}
.eyebrow {{
  display: inline-flex;
  align-items: center;
  gap: 10px;
  padding: 9px 18px;
  border-radius: 28px;
  background: rgba(0,188,212,0.14);
  border: 1px solid rgba(0,188,212,0.38);
  color: #00BCD4;
  font-size: 16px;
  font-weight: 700;
  letter-spacing: 1.6px;
  text-transform: uppercase;
  margin-bottom: 24px;
}}
.eyebrow .edot {{
  width: 9px;
  height: 9px;
  border-radius: 50%;
  background: #00BCD4;
  box-shadow: 0 0 10px #00BCD4;
}}
.headline {{
  font-size: 76px;
  font-weight: 800;
  letter-spacing: -1.2px;
  line-height: 1.06;
  margin-bottom: 22px;
}}
.lead {{
  font-size: 28px;
  color: #A8AEC9;
  line-height: 1.45;
  margin-bottom: 36px;
  max-width: 820px;
}}
.chip-grid {{
  display: flex;
  flex-wrap: wrap;
  gap: 14px;
  max-width: 780px;
}}
.mchip {{
  padding: 13px 24px;
  border-radius: 16px;
  font-size: 21px;
  font-weight: 600;
  background: rgba(30,30,53,0.92);
  border: 1.5px solid rgba(255,255,255,0.10);
  color: #9EA6C4;
}}
.mchip.lit {{
  color: #06121A;
  background: #00BCD4;
  border-color: #00BCD4;
  box-shadow: 0 0 28px rgba(0,188,212,0.45);
}}
.mchip.seen {{
  color: #FFFFFF;
  border-color: rgba(0,188,212,0.42);
  background: rgba(0,188,212,0.14);
}}

/* Scene 2 mode bar inside phone */
.p-modes {{
  height: 46px;
  display: flex;
  align-items: center;
  padding: 0 10px;
  gap: 14px;
  background: #111123;
  overflow: hidden;
  flex-shrink: 0;
}}
.p-mode {{
  font-size: 14px;
  color: #9E9EB8;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 6px;
  white-space: nowrap;
}}
.p-mode.on {{ color: #00BCD4; font-weight: 600; }}
.p-mode-bar {{ width: 28px; height: 3px; border-radius: 2px; background: transparent; }}
.p-mode.on .p-mode-bar {{ background: #00BCD4; }}

/* Scene 4 Dual phones */
.dual-wrap {{
  width: 1700px;
  display: flex;
  flex-direction: column;
  align-items: center;
}}
.dual-header {{
  text-align: center;
  margin-bottom: 34px;
}}
.dual-header h2 {{
  font-size: 64px;
  font-weight: 800;
  letter-spacing: -0.9px;
  margin-bottom: 10px;
}}
.dual-header p {{
  font-size: 26px;
  color: #A8AEC9;
}}
.dual-phones {{
  display: flex;
  gap: 72px;
  align-items: center;
  justify-content: center;
}}
.phone-sm {{
  width: 430px;
  height: 790px;
  border-radius: 48px;
  background: #1A2038;
  padding: 11px;
  box-shadow: 0 32px 80px rgba(0,0,0,0.72), 0 0 0 2px rgba(255,255,255,0.12), 0 0 50px rgba(0,188,212,0.14);
}}
.phone-sm .phone-screen {{ border-radius: 38px; }}

/* Scene 5 Languages */
.lang-wrap {{
  width: 1560px;
  text-align: center;
}}
.lang-wrap h2 {{
  font-size: 76px;
  font-weight: 800;
  letter-spacing: -1.1px;
  margin-bottom: 14px;
}}
.lang-wrap p {{
  font-size: 30px;
  color: #A8AEC9;
  margin-bottom: 56px;
}}
.lang-grid {{
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 24px;
}}
.lang-card {{
  padding: 28px 20px;
  border-radius: 22px;
  background: rgba(30,30,53,0.92);
  border: 1.5px solid rgba(0,188,212,0.22);
  box-shadow: 0 18px 40px rgba(0,0,0,0.35);
}}
.lang-native {{
  font-size: 36px;
  font-weight: 700;
  color: #FFFFFF;
  margin-bottom: 8px;
}}
.lang-en {{
  font-size: 18px;
  color: #00BCD4;
  font-weight: 500;
  letter-spacing: 0.6px;
}}

/* Scene 6 Outro */
.outro-wrap {{
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
  position: relative;
}}
.outro-icon {{
  width: 240px;
  height: 240px;
  border-radius: 54px;
  overflow: hidden;
  border: 2.5px solid rgba(0,188,212,0.5);
  box-shadow: 0 32px 84px rgba(0,0,0,0.75), 0 0 70px rgba(0,188,212,0.28);
  position: relative;
  z-index: 2;
}}
.outro-icon img {{ width: 100%; height: 100%; display: block; }}
.outro-title {{
  font-size: 88px;
  font-weight: 800;
  letter-spacing: -1.4px;
  margin-top: 34px;
  z-index: 2;
}}
.outro-tag {{
  font-size: 28px;
  color: #00BCD4;
  letter-spacing: 4px;
  text-transform: uppercase;
  font-weight: 600;
  margin-top: 10px;
  z-index: 2;
}}
.outro-pills {{
  display: flex;
  gap: 16px;
  margin-top: 36px;
  z-index: 2;
}}
.outro-pill {{
  padding: 12px 24px;
  border-radius: 14px;
  background: rgba(30,30,53,0.92);
  border: 1px solid rgba(255,255,255,0.12);
  font-size: 21px;
  font-weight: 500;
  color: #E8EAF6;
}}
.cta-btn {{
  margin-top: 42px;
  padding: 20px 48px;
  border-radius: 40px;
  background: linear-gradient(135deg, #00BCD4 0%, #2196F3 100%);
  color: #050B16;
  font-size: 26px;
  font-weight: 800;
  letter-spacing: 0.4px;
  box-shadow: 0 18px 46px rgba(0,188,212,0.38);
  z-index: 2;
}}
</style>
</head>
<body>
<div id="stage">
  <div class="bg-grid" id="bgGrid"></div>

  <!-- SCENE 1: HOOK (0.0 - 3.0s) -->
  <div class="scene" id="scene1">
    <div class="hook-wrap">
      <div class="radar-ring" id="r1" style="width:320px;height:320px;"></div>
      <div class="radar-ring" id="r2" style="width:520px;height:520px;"></div>
      <div class="radar-ring" id="r3" style="width:740px;height:740px;"></div>
      <div class="hook-icon" id="hookIcon">
        <canvas id="hookDial" width="220" height="220"></canvas>
      </div>
      <div class="hook-title" id="hookTitle">Find true <span class="cyan">north.</span><br>Anywhere.</div>
      <div class="hook-sub" id="hookSub">ProCompass — Precision Navigation &amp; Weather Toolkit</div>
    </div>
  </div>

  <!-- SCENE 2: 7 COMPASS MODES (3.0 - 7.0s) -->
  <div class="scene" id="scene2">
    <div class="split">
      <div class="phone" id="s2Phone">
        <div class="phone-screen">
          <div class="p-status"><span>9:41</span><div class="p-hole"></div><span>5G • 100%</span></div>
          <div class="p-appbar"><span>☰</span><span style="flex:1;">Smart Compass</span><span>⚙</span></div>
          <div class="p-modes" id="s2ModeBar"></div>
          <div style="padding:10px 20px;display:flex;justify-content:space-between;align-items:center;background:#111123;flex-shrink:0;">
            <div>
              <div style="font-size:10px;color:#9E9EB8;letter-spacing:1.4px;font-weight:600;">STRENGTH</div>
              <div><span id="s2Ut" style="font-size:24px;">48</span><span style="font-size:14px;color:#9E9EB8;"> μT</span></div>
            </div>
            <div style="padding:5px 14px;border-radius:20px;background:rgba(76,175,80,0.14);border:1px solid rgba(76,175,80,0.45);color:#4CAF50;font-size:12px;font-weight:600;">◉ High Accuracy</div>
          </div>
          <div id="s2DialBg" style="flex:1;background:#000;position:relative;display:flex;align-items:center;justify-content:center;overflow:hidden;">
            <svg id="s2MapSvg" width="444" height="580" viewBox="0 0 444 580" style="position:absolute;inset:0;display:none;">
              <rect width="444" height="580" fill="#E8ECEF"/>
              <path d="M0,0 L160,0 L130,150 L0,120 Z" fill="#C8E6C9"/>
              <path d="M290,340 L444,320 L444,580 L250,580 Z" fill="#BBDEFB"/>
              <g stroke="#FFF" stroke-width="7" fill="none">
                <path d="M0,110 L444,140"/><path d="M0,250 L444,220"/><path d="M0,390 L444,410"/>
                <path d="M100,0 L80,580"/><path d="M220,0 L235,580"/><path d="M350,0 L315,580"/>
              </g>
              <g stroke="#FDD835" stroke-width="11" fill="none">
                <path d="M-10,310 Q180,280 460,235"/>
                <path d="M160,-10 Q200,240 270,590"/>
              </g>
              <circle cx="222" cy="285" r="22" fill="rgba(0,188,212,0.22)" stroke="rgba(0,188,212,0.5)" stroke-width="1.5"/>
              <circle cx="222" cy="285" r="8" fill="#00BCD4" stroke="#FFF" stroke-width="2.5"/>
            </svg>
            <canvas id="s2Dial" width="400" height="400" style="position:relative;z-index:2;"></canvas>
          </div>
          <div id="s2Footer" style="padding:10px 14px 12px;text-align:center;background:#111123;flex-shrink:0;">
            <div style="font-size:36px;font-weight:400;"><span id="s2Deg">24</span> <span id="s2Card">NE</span> <span style="font-size:14px;color:#9E9EB8;">DEG</span></div>
            <div style="font-size:13px;color:#9E9EB8;margin-top:2px;">37° 46' 29" N, 122° 25' 10" W</div>
            <div id="s2Place" style="font-size:12px;color:#6B6B80;margin-top:2px;">San Francisco, California</div>
          </div>
          <div class="p-nav">
            <div class="p-nav-item active"><div class="p-nav-ind"></div><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#00BCD4" stroke-width="2"><circle cx="12" cy="12" r="9.5"/><polygon points="15.5,8.5 13.5,13.5 8.5,15.5 10.5,10.5" fill="#00BCD4"/></svg><span>Compass</span></div>
            <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><rect x="2.5" y="7" width="19" height="10" rx="2"/><line x1="8" y1="7" x2="8" y2="11"/><line x1="12" y1="7" x2="12" y2="12.5"/><line x1="16" y1="7" x2="16" y2="11"/></svg><span>Level</span></div>
            <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><path d="M18 10h-1.26A6 6 0 1 0 6 14.5h12a3.5 3.5 0 0 0 0-7z"/></svg><span>Weather</span></div>
            <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><path d="M12 21s-6-5.3-6-10a6 6 0 1 1 12 0c0 4.7-6 10-6 10z"/><circle cx="12" cy="11" r="2"/></svg><span>Location</span></div>
          </div>
        </div>
      </div>
      <div class="copy-col" id="s2Copy">
        <div class="eyebrow"><span class="edot"></span> ProCompass</div>
        <div class="headline"><span class="cyan">7 Specialized</span><br>Compass Modes</div>
        <div class="lead">Instant switching between classic dials, live OpenStreetMap &amp; satellite overlays, camera reticle, bold digital arrow, and low-glare red night mode.</div>
        <div class="chip-grid" id="s2Chips"></div>
      </div>
    </div>
  </div>

  <!-- SCENE 3: SPIRIT LEVEL (7.0 - 11.0s) -->
  <div class="scene" id="scene3">
    <div class="split">
      <div class="copy-col" id="s3Copy">
        <div class="eyebrow"><span class="edot" style="background:#4CAF50;box-shadow:0 0 10px #4CAF50;"></span> Inclinometer</div>
        <div class="headline">Dual-Axis<br><span class="green">Spirit Level</span></div>
        <div class="lead">Measure pitch, roll, and total tilt simultaneously — with instant visual confirmation and haptic lock the moment you hit level.</div>
        <div style="display:flex;gap:18px;">
          <div style="padding:18px 26px;border-radius:18px;background:rgba(30,30,53,0.92);border:1px solid rgba(76,175,80,0.35);">
            <div style="font-size:15px;color:#9E9EB8;font-weight:600;letter-spacing:1.4px;">THRESHOLD</div>
            <div style="font-size:32px;font-weight:700;color:#4CAF50;margin-top:4px;">±1.5°</div>
          </div>
          <div style="padding:18px 26px;border-radius:18px;background:rgba(30,30,53,0.92);border:1px solid rgba(0,188,212,0.35);">
            <div style="font-size:15px;color:#9E9EB8;font-weight:600;letter-spacing:1.4px;">FEEDBACK</div>
            <div style="font-size:32px;font-weight:700;color:#00BCD4;margin-top:4px;">Haptic Lock</div>
          </div>
        </div>
      </div>
      <div class="phone" id="s3Phone">
        <div class="phone-screen">
          <div class="p-status"><span>9:41</span><div class="p-hole"></div><span>5G • 100%</span></div>
          <div class="p-appbar"><span>☰</span><span style="flex:1;">Level</span><span>⚙</span></div>
          <div style="flex:1;padding:18px 24px;display:flex;flex-direction:column;justify-content:space-between;background:#111123;position:relative;">
            <div id="s3Banner" style="padding:11px 18px;border-radius:14px;background:rgba(76,175,80,0.14);border:1.5px solid rgba(76,175,80,0.5);text-align:center;color:#4CAF50;font-size:18px;font-weight:700;opacity:0;">✓ Perfectly Level!</div>
            <div style="display:flex;align-items:center;justify-content:center;position:relative;">
              <div id="s3Ripple" style="position:absolute;width:300px;height:300px;border-radius:50%;border:3px solid #4CAF50;opacity:0;pointer-events:none;"></div>
              <div id="s3Outer" style="width:316px;height:316px;border-radius:50%;background:#1A1A2E;border:2.5px solid #FFA726;position:relative;display:flex;align-items:center;justify-content:center;box-shadow:inset 0 0 30px rgba(0,0,0,0.6);">
                <div style="position:absolute;left:20px;right:20px;height:1px;background:rgba(255,255,255,0.14);"></div>
                <div style="position:absolute;top:20px;bottom:20px;width:1px;background:rgba(255,255,255,0.14);"></div>
                <div style="position:absolute;width:220px;height:220px;border-radius:50%;border:1px solid rgba(255,255,255,0.12);"></div>
                <div style="position:absolute;width:128px;height:128px;border-radius:50%;border:1px solid rgba(255,255,255,0.14);"></div>
                <div id="s3CenterRing" style="position:absolute;width:66px;height:66px;border-radius:50%;border:1.5px dashed rgba(255,167,38,0.65);"></div>
                <div id="s3Bubble" style="width:44px;height:44px;border-radius:50%;background:#FFA726;box-shadow:0 0 24px rgba(255,167,38,0.8);"></div>
              </div>
            </div>
            <div style="display:flex;gap:14px;">
              <div style="flex:1;background:#1E1E35;border:1px solid #2A2A3E;border-radius:16px;padding:14px 16px;">
                <div style="font-size:11px;color:#9E9EB8;letter-spacing:1.4px;font-weight:600;">PITCH</div>
                <div id="s3Pitch" style="font-size:24px;margin-top:4px;">6.4°</div>
              </div>
              <div style="flex:1;background:#1E1E35;border:1px solid #2A2A3E;border-radius:16px;padding:14px 16px;">
                <div style="font-size:11px;color:#9E9EB8;letter-spacing:1.4px;font-weight:600;">ROLL</div>
                <div id="s3Roll" style="font-size:24px;margin-top:4px;">-4.8°</div>
              </div>
            </div>
            <div id="s3TotalCard" style="background:#1E1E35;border:1.5px solid rgba(255,167,38,0.45);border-radius:20px;padding:20px;text-align:center;">
              <div style="font-size:11px;color:#9E9EB8;letter-spacing:1.8px;font-weight:600;">TOTAL TILT</div>
              <div id="s3Total" style="font-size:52px;font-weight:200;color:#FFA726;margin:4px 0;">8.0°</div>
              <div id="s3Desc" style="font-size:15px;color:#FFA726;">Slightly tilted</div>
            </div>
          </div>
          <div class="p-nav">
            <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><circle cx="12" cy="12" r="9.5"/><polygon points="15.5,8.5 13.5,13.5 8.5,15.5 10.5,10.5" fill="#6B6B80"/></svg><span>Compass</span></div>
            <div class="p-nav-item active"><div class="p-nav-ind"></div><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#00BCD4" stroke-width="2"><rect x="2.5" y="7" width="19" height="10" rx="2"/><line x1="8" y1="7" x2="8" y2="11"/><line x1="12" y1="7" x2="12" y2="12.5"/><line x1="16" y1="7" x2="16" y2="11"/></svg><span>Level</span></div>
            <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><path d="M18 10h-1.26A6 6 0 1 0 6 14.5h12a3.5 3.5 0 0 0 0-7z"/></svg><span>Weather</span></div>
            <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><path d="M12 21s-6-5.3-6-10a6 6 0 1 1 12 0c0 4.7-6 10-6 10z"/><circle cx="12" cy="11" r="2"/></svg><span>Location</span></div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- SCENE 4: LIVE WEATHER & GPS (11.0 - 15.0s) -->
  <div class="scene" id="scene4">
    <div class="dual-wrap">
      <div class="dual-header" id="s4Header">
        <h2>Live <span class="cyan">Weather</span> &amp; <span class="cyan">GPS</span></h2>
        <p>Hourly charts, 7-day forecasts &amp; 5 pro coordinate formats</p>
      </div>
      <div class="dual-phones">
        <!-- Weather Phone -->
        <div class="phone-sm" id="s4Weather">
          <div class="phone-screen">
            <div class="p-status"><span>9:41</span><div class="p-hole"></div><span>5G • 100%</span></div>
            <div class="p-appbar"><span>☰</span><span style="flex:1;">Live Weather</span><span>⚙</span></div>
            <div style="flex:1;padding:12px 18px;display:flex;flex-direction:column;justify-content:space-between;">
              <div style="background:#1E1E35;border:1px solid #2A2A3E;border-radius:14px;padding:10px 14px;display:flex;justify-content:space-between;align-items:center;">
                <div>
                  <div style="font-size:15px;font-weight:600;">San Francisco, US</div>
                  <div style="font-size:10px;color:#6B6B80;">Live GPS • Updated just now</div>
                </div>
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#FFFFFF" stroke-width="2.2"><circle cx="11" cy="11" r="7"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
              </div>
              <div style="display:flex;justify-content:space-between;align-items:center;padding:0 4px;">
                <div>
                  <div style="font-size:66px;font-weight:200;line-height:1;">22°</div>
                  <div style="font-size:18px;font-weight:500;">Clear Sky</div>
                  <div style="font-size:13px;color:#00BCD4;margin-top:4px;">Wind 14.2 km/h</div>
                </div>
                <svg width="86" height="86" viewBox="0 0 24 24" fill="#FFB300"><circle cx="12" cy="12" r="5"/><g stroke="#FFB300" stroke-width="2" stroke-linecap="round"><line x1="12" y1="2" x2="12" y2="4"/><line x1="12" y1="20" x2="12" y2="22"/><line x1="2" y1="12" x2="4" y2="12"/><line x1="20" y1="12" x2="22" y2="12"/><line x1="4.9" y1="4.9" x2="6.3" y2="6.3"/><line x1="17.7" y1="17.7" x2="19.1" y2="19.1"/><line x1="4.9" y1="19.1" x2="6.3" y2="17.7"/><line x1="17.7" y1="6.3" x2="19.1" y2="4.9"/></g></svg>
              </div>
              <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:8px;">
                <div style="background:#1E1E35;border:1px solid #2A2A3E;border-radius:12px;padding:10px 6px;text-align:center;"><div style="font-size:15px;font-weight:600;">62<span style="font-size:10px;color:#9E9EB8;"> %</span></div><div style="font-size:10px;color:#6B6B80;">Humidity</div></div>
                <div style="background:#1E1E35;border:1px solid #2A2A3E;border-radius:12px;padding:10px 6px;text-align:center;"><div style="font-size:15px;font-weight:600;">14<span style="font-size:10px;color:#9E9EB8;"> km/h</span></div><div style="font-size:10px;color:#6B6B80;">Wind</div></div>
                <div style="background:#1E1E35;border:1px solid #2A2A3E;border-radius:12px;padding:10px 6px;text-align:center;"><div style="font-size:15px;font-weight:600;">1016<span style="font-size:9px;color:#9E9EB8;"> hPa</span></div><div style="font-size:10px;color:#6B6B80;">Pressure</div></div>
                <div style="background:#1E1E35;border:1px solid #2A2A3E;border-radius:12px;padding:10px 6px;text-align:center;"><div style="font-size:15px;font-weight:600;">4.2<span style="font-size:10px;color:#9E9EB8;"> UV</span></div><div style="font-size:10px;color:#6B6B80;">UV Index</div></div>
                <div style="background:#1E1E35;border:1px solid #2A2A3E;border-radius:12px;padding:10px 6px;text-align:center;"><div style="font-size:15px;font-weight:600;">22°</div><div style="font-size:10px;color:#6B6B80;">Feels Like</div></div>
                <div style="background:#1E1E35;border:1px solid #2A2A3E;border-radius:12px;padding:10px 6px;text-align:center;"><div style="font-size:15px;font-weight:600;">23°</div><div style="font-size:10px;color:#6B6B80;">Day Max</div></div>
              </div>
              <div style="background:#1E1E35;border:1px solid #2A2A3E;border-radius:14px;padding:12px 14px;">
                <div style="font-size:11px;color:#9E9EB8;letter-spacing:1.2px;font-weight:600;margin-bottom:6px;">24-HOUR FORECAST</div>
                <svg width="348" height="90" viewBox="0 0 348 90">
                  <path id="s4ChartArea" d="M8,50 C60,34 100,18 148,26 C200,34 245,68 292,62 C318,58 332,44 340,38 L340,84 L8,84 Z" fill="rgba(0,188,212,0.14)"/>
                  <path id="s4ChartLine" d="M8,50 C60,34 100,18 148,26 C200,34 245,68 292,62 C318,58 332,44 340,38" fill="none" stroke="#00BCD4" stroke-width="3.5" stroke-linecap="round" stroke-dasharray="420" stroke-dashoffset="420"/>
                </svg>
              </div>
              <div style="display:flex;flex-direction:column;gap:6px;">
                <div style="background:#1E1E35;border-radius:10px;padding:9px 14px;display:flex;justify-content:space-between;font-size:14px;"><span>Thursday</span><span style="color:#9E9EB8;">14° / <b style="color:#fff;">23°</b></span></div>
                <div style="background:#1E1E35;border-radius:10px;padding:9px 14px;display:flex;justify-content:space-between;font-size:14px;"><span>Friday</span><span style="color:#9E9EB8;">13° / <b style="color:#fff;">21°</b></span></div>
              </div>
            </div>
            <div class="p-nav">
              <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><circle cx="12" cy="12" r="9.5"/><polygon points="15.5,8.5 13.5,13.5 8.5,15.5 10.5,10.5" fill="#6B6B80"/></svg><span>Compass</span></div>
              <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><rect x="2.5" y="7" width="19" height="10" rx="2"/><line x1="8" y1="7" x2="8" y2="11"/><line x1="12" y1="7" x2="12" y2="12.5"/><line x1="16" y1="7" x2="16" y2="11"/></svg><span>Level</span></div>
              <div class="p-nav-item active"><div class="p-nav-ind"></div><svg width="20" height="20" viewBox="0 0 24 24" fill="#00BCD4" stroke="#00BCD4" stroke-width="2"><path d="M18 10h-1.26A6 6 0 1 0 6 14.5h12a3.5 3.5 0 0 0 0-7z"/></svg><span>Weather</span></div>
              <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><path d="M12 21s-6-5.3-6-10a6 6 0 1 1 12 0c0 4.7-6 10-6 10z"/><circle cx="12" cy="11" r="2"/></svg><span>Location</span></div>
            </div>
          </div>
        </div>

        <!-- GPS Phone -->
        <div class="phone-sm" id="s4Gps">
          <div class="phone-screen">
            <div class="p-status"><span>9:41</span><div class="p-hole"></div><span>5G • 100%</span></div>
            <div class="p-appbar"><span>☰</span><span style="flex:1;">Live Location</span><span>⚙</span></div>
            <div style="height:260px;position:relative;overflow:hidden;flex-shrink:0;">
              <svg width="408" height="260" viewBox="0 0 408 260" style="position:absolute;inset:0;">
                <rect width="408" height="260" fill="#EAECEF"/>
                <path d="M295,0 L408,0 L408,165 L325,150 Z" fill="#B3D9FF"/>
                <rect x="34" y="34" width="94" height="72" rx="10" fill="#C8E6C9"/>
                <g stroke="#FFF" stroke-width="7"><path d="M0,90 L408,78"/><path d="M0,180 L408,190"/><path d="M120,0 L110,260"/><path d="M204,0 L204,260"/></g>
                <g stroke="#FFD54F" stroke-width="11" fill="none"><path d="M-10,136 Q180,145 420,108"/><path d="M170,-10 Q204,130 232,270"/></g>
                <circle id="s4PinRing" cx="204" cy="132" r="24" fill="rgba(0,188,212,0.2)" stroke="rgba(0,188,212,0.55)" stroke-width="1.5"/>
                <circle cx="204" cy="132" r="9" fill="#00BCD4" stroke="#FFF" stroke-width="3"/>
              </svg>
            </div>
            <div style="flex:1;padding:16px 20px;display:flex;flex-direction:column;justify-content:space-between;">
              <div>
                <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px;">
                  <div style="padding:5px 12px;border-radius:18px;background:rgba(76,175,80,0.14);border:1px solid rgba(76,175,80,0.45);color:#4CAF50;font-size:12px;font-weight:600;">◉ Excellent GPS</div>
                  <div id="s4FmtBadge" style="padding:5px 12px;border-radius:12px;background:rgba(0,188,212,0.18);border:1px solid #00BCD4;color:#00BCD4;font-size:12px;font-weight:700;letter-spacing:1px;">DMS</div>
                </div>
                <div style="display:flex;justify-content:space-between;padding:11px 0;border-bottom:1px solid rgba(255,255,255,0.06);font-size:15px;"><span>Coordinates</span><span id="s4Coords" style="color:#00BCD4;font-weight:600;">37° 46' 29" N</span></div>
                <div style="display:flex;justify-content:space-between;padding:11px 0;border-bottom:1px solid rgba(255,255,255,0.06);font-size:15px;"><span>Altitude</span><span style="color:#9E9EB8;">16m (52 ft)</span></div>
                <div style="display:flex;justify-content:space-between;padding:11px 0;border-bottom:1px solid rgba(255,255,255,0.06);font-size:15px;"><span>Speed</span><span style="color:#9E9EB8;">0.0 km/h</span></div>
                <div style="display:flex;justify-content:space-between;padding:11px 0;font-size:15px;"><span>Heading</span><span style="color:#9E9EB8;">24.0°</span></div>
              </div>
              <div style="display:flex;justify-content:space-evenly;padding-top:6px;">
                <div style="text-align:center;"><div style="width:50px;height:50px;border-radius:50%;background:#7C4DFF;display:flex;align-items:center;justify-content:center;margin:0 auto 4px;"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2.2"><rect x="9" y="9" width="11" height="11" rx="2"/><path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"/></svg></div><div style="font-size:12px;color:#9E9EB8;">Copy</div></div>
                <div style="text-align:center;"><div style="width:50px;height:50px;border-radius:50%;background:#4CAF50;display:flex;align-items:center;justify-content:center;margin:0 auto 4px;"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2.2"><circle cx="18" cy="5" r="3"/><circle cx="6" cy="12" r="3"/><circle cx="18" cy="19" r="3"/><line x1="8.6" y1="13.5" x2="15.4" y2="17.5"/><line x1="15.4" y1="6.5" x2="8.6" y2="10.5"/></svg></div><div style="font-size:12px;color:#9E9EB8;">Share</div></div>
                <div style="text-align:center;"><div style="width:50px;height:50px;border-radius:50%;background:#E53935;display:flex;align-items:center;justify-content:center;margin:0 auto 4px;"><svg width="22" height="22" viewBox="0 0 24 24" fill="white"><path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5a2.5 2.5 0 1 1 0-5 2.5 2.5 0 0 1 0 5z"/></svg></div><div style="font-size:12px;color:#9E9EB8;">Share Pin</div></div>
              </div>
            </div>
            <div class="p-nav">
              <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><circle cx="12" cy="12" r="9.5"/><polygon points="15.5,8.5 13.5,13.5 8.5,15.5 10.5,10.5" fill="#6B6B80"/></svg><span>Compass</span></div>
              <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><rect x="2.5" y="7" width="19" height="10" rx="2"/><line x1="8" y1="7" x2="8" y2="11"/><line x1="12" y1="7" x2="12" y2="12.5"/><line x1="16" y1="7" x2="16" y2="11"/></svg><span>Level</span></div>
              <div class="p-nav-item"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6B6B80" stroke-width="2"><path d="M18 10h-1.26A6 6 0 1 0 6 14.5h12a3.5 3.5 0 0 0 0-7z"/></svg><span>Weather</span></div>
              <div class="p-nav-item active"><div class="p-nav-ind"></div><svg width="20" height="20" viewBox="0 0 24 24" fill="#00BCD4" stroke="#00BCD4" stroke-width="2"><path d="M12 21s-6-5.3-6-10a6 6 0 1 1 12 0c0 4.7-6 10-6 10z"/><circle cx="12" cy="11" r="2" fill="#0D0D1F"/></svg><span>Location</span></div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- SCENE 5: 12 LANGUAGES (15.0 - 17.0s) -->
  <div class="scene" id="scene5">
    <div class="lang-wrap">
      <h2 id="s5Title">Built for the <span class="cyan">world.</span></h2>
      <p id="s5Sub">12 Languages with automatic Right-to-Left (RTL) support</p>
      <div class="lang-grid" id="langGrid"></div>
    </div>
  </div>

  <!-- SCENE 6: OUTRO (17.0 - 20.0s) -->
  <div class="scene" id="scene6">
    <div class="outro-wrap">
      <div class="radar-ring" id="or1" style="width:360px;height:360px;top:-60px;"></div>
      <div class="radar-ring" id="or2" style="width:540px;height:540px;top:-150px;border-color:rgba(0,188,212,0.18);"></div>
      <div class="outro-icon" id="outroIcon"><img src="{ICON_URI}" alt="ProCompass"/></div>
      <div class="outro-title" id="outroTitle">Pro<span class="cyan">Compass</span></div>
      <div class="outro-tag" id="outroTag">Accurate &amp; Digital</div>
      <div class="outro-pills" id="outroPills">
        <div class="outro-pill">7 Compass Modes</div>
        <div class="outro-pill">Spirit Level</div>
        <div class="outro-pill">Live Weather</div>
        <div class="outro-pill">GPS &amp; 12 Languages</div>
      </div>
      <div class="cta-btn" id="outroCta">Available on Google Play</div>
    </div>
  </div>

  <div class="dip" id="dip"></div>
</div>

<script>
// Deterministic easing helpers
const clamp = (v, a = 0, b = 1) => Math.max(a, Math.min(b, v));
const prog = (t, t0, t1) => clamp((t - t0) / (t1 - t0));
const easeOutCubic = x => 1 - Math.pow(1 - x, 3);
const easeInOutCubic = x => x < 0.5 ? 4 * x * x * x : 1 - Math.pow(-2 * x + 2, 3) / 2;
const easeOutBack = x => {{
  const c1 = 1.70158, c3 = c1 + 1;
  return 1 + c3 * Math.pow(x - 1, 3) + c1 * Math.pow(x - 1, 2);
}};
const elasticOut = x => {{
  if (x <= 0) return 0;
  if (x >= 1) return 1;
  return Math.pow(2, -10 * x) * Math.sin((x * 10 - 0.75) * ((2 * Math.PI) / 3)) + 1;
}};

const MODES = ["Camera", "Digital", "Standard", "Telescope", "Night", "Satellite", "Map"];
const LANGS = [
  ["English", "ENGLISH"],
  ["हिन्दी", "HINDI"],
  ["Deutsch", "GERMAN"],
  ["தமிழ்", "TAMIL"],
  ["తెలుగు", "TELUGU"],
  ["ਪੰਜਾਬੀ", "PUNJABI"],
  ["ગુજરાતી", "GUJARATI"],
  ["اردو", "URDU • RTL"],
  ["Español", "SPANISH"],
  ["Français", "FRENCH"],
  ["العربية", "ARABIC • RTL"],
  ["मराठी", "MARATHI"]
];
const COORD_FORMATS = [
  ["DMS", "37° 46' 29\\" N"],
  ["DD", "37.77490° N"],
  ["UTM", "10S 551133 4180998"],
  ["MGRS", "10SEG 5113 8099"]
];

// Build static DOM elements once
const s2Chips = document.getElementById("s2Chips");
MODES.forEach((m, i) => {{
  const el = document.createElement("div");
  el.className = "mchip";
  el.id = "mchip-" + i;
  el.textContent = m;
  s2Chips.appendChild(el);
}});

const s2ModeBar = document.getElementById("s2ModeBar");
MODES.forEach((m, i) => {{
  const el = document.createElement("div");
  el.className = "p-mode";
  el.id = "pmode-" + i;
  el.innerHTML = `<span>${{m}}</span><div class="p-mode-bar"></div>`;
  s2ModeBar.appendChild(el);
}});

const langGrid = document.getElementById("langGrid");
LANGS.forEach(([native, en], i) => {{
  const el = document.createElement("div");
  el.className = "lang-card";
  el.id = "lang-" + i;
  el.innerHTML = `<div class="lang-native">${{native}}</div><div class="lang-en">${{en}}</div>`;
  langGrid.appendChild(el);
}});

function drawHookIcon(needleDeg) {{
  const c = document.getElementById("hookDial");
  const ctx = c.getContext("2d");
  const w = c.width, h = c.height, cx = w / 2, cy = h / 2;
  const g = ctx.createRadialGradient(cx, cy, 10, cx, cy, 140);
  g.addColorStop(0, "#0B1224");
  g.addColorStop(1, "#060C1C");
  ctx.fillStyle = g;
  ctx.fillRect(0, 0, w, h);

  // Dual cyan concentric rings matching app_logo.png
  [84, 65, 58].forEach((r, idx) => {{
    ctx.beginPath();
    ctx.arc(cx, cy, r, 0, Math.PI * 2);
    ctx.strokeStyle = idx === 0 ? "rgba(70,130,145,0.85)" : "rgba(55,105,120,0.6)";
    ctx.lineWidth = idx === 0 ? 1.8 : 1.1;
    ctx.stroke();
  }});

  ctx.save();
  ctx.translate(cx, cy);
  ctx.rotate((needleDeg * Math.PI) / 180);

  // White north blade
  ctx.beginPath();
  ctx.moveTo(0, -76);
  ctx.lineTo(-14, 0);
  ctx.lineTo(14, 0);
  ctx.closePath();
  ctx.fillStyle = "#F5F7FA";
  ctx.fill();

  // Red south blade
  ctx.beginPath();
  ctx.moveTo(0, 76);
  ctx.lineTo(-14, 0);
  ctx.lineTo(14, 0);
  ctx.closePath();
  ctx.fillStyle = "#E51C1C";
  ctx.fill();

  // Center cyan pivot
  ctx.beginPath();
  ctx.arc(0, 0, 14, 0, Math.PI * 2);
  ctx.fillStyle = "#080E1E";
  ctx.fill();
  ctx.beginPath();
  ctx.arc(0, 0, 10, 0, Math.PI * 2);
  ctx.fillStyle = "#00F0FF";
  ctx.fill();
  ctx.restore();
}}

function drawCompass(canvasId, heading, style) {{
  const canvas = document.getElementById(canvasId);
  const ctx = canvas.getContext("2d");
  const w = canvas.width, h = canvas.height;
  const cx = w / 2, cy = h / 2;
  const radius = Math.min(w, h) / 2 * 0.88;
  const ringW = radius * style.ringW;
  const innerR = radius - ringW;

  ctx.clearRect(0, 0, w, h);

  if (style.arrowOnly) {{
    ctx.save();
    ctx.translate(cx, cy);
    ctx.rotate(-heading * Math.PI / 180);
    const sz = radius * 0.72;
    ctx.beginPath();
    ctx.moveTo(0, -sz);
    ctx.lineTo(sz * 0.56, sz * 0.45);
    ctx.lineTo(0, sz * 0.14);
    ctx.lineTo(-sz * 0.56, sz * 0.45);
    ctx.closePath();
    ctx.fillStyle = "#E53935";
    ctx.fill();
    ctx.strokeStyle = "#FF5252";
    ctx.lineWidth = 2;
    ctx.stroke();
    ctx.restore();
    return;
  }}

  ctx.save();
  ctx.translate(cx, cy);
  ctx.rotate(-heading * Math.PI / 180);

  ctx.beginPath();
  ctx.arc(0, 0, radius - ringW / 2, 0, Math.PI * 2);
  ctx.strokeStyle = style.ring;
  ctx.lineWidth = ringW;
  ctx.stroke();

  if (style.inner !== "transparent") {{
    ctx.beginPath();
    ctx.arc(0, 0, innerR, 0, Math.PI * 2);
    ctx.fillStyle = style.inner;
    ctx.fill();
  }}

  if (style.star) {{
    ctx.fillStyle = "rgba(150,150,150,0.16)";
    for (let i = 0; i < 8; i++) {{
      const a = i * Math.PI / 4 - Math.PI / 2;
      const oR = i % 2 === 0 ? innerR * 0.45 : innerR * 0.23;
      ctx.beginPath();
      ctx.moveTo(0, 0);
      ctx.lineTo(oR * Math.cos(a - Math.PI / 16), oR * Math.sin(a - Math.PI / 16));
      ctx.lineTo(oR * Math.cos(a), oR * Math.sin(a));
      ctx.lineTo(oR * Math.cos(a + Math.PI / 16), oR * Math.sin(a + Math.PI / 16));
      ctx.closePath();
      ctx.fill();
    }}
  }}

  ctx.lineCap = "round";
  for (let i = 0; i < 360; i += 3) {{
    const a = i * Math.PI / 180 - Math.PI / 2;
    const maj = i % 30 === 0, med = i % 9 === 0;
    const tLen = style.transparent
      ? (maj ? ringW * 0.85 : ringW * 0.45)
      : (maj ? ringW * 1.45 : (med ? ringW * 0.85 : ringW * 0.5));
    const rOut = radius - ringW * 0.14;
    ctx.beginPath();
    ctx.moveTo(rOut * Math.cos(a), rOut * Math.sin(a));
    ctx.lineTo((rOut - tLen) * Math.cos(a), (rOut - tLen) * Math.sin(a));
    ctx.strokeStyle = maj ? style.majTick : style.tick;
    ctx.lineWidth = maj ? 2.4 : 1.1;
    ctx.stroke();
  }}

  const cards = ["N", "E", "S", "W"];
  ctx.textAlign = "center";
  ctx.textBaseline = "middle";
  cards.forEach((lbl, i) => {{
    const deg = i * 90;
    const a = deg * Math.PI / 180 - Math.PI / 2;
    ctx.save();
    ctx.translate(innerR * 0.68 * Math.cos(a), innerR * 0.68 * Math.sin(a));
    ctx.rotate(deg * Math.PI / 180);
    ctx.font = `700 ${{Math.round(innerR * 0.18)}}px Roboto, sans-serif`;
    ctx.fillStyle = lbl === "N" ? style.nCol : style.lbl;
    ctx.fillText(lbl, 0, 0);
    ctx.restore();
  }});

  for (let deg = 0; deg < 360; deg += 30) {{
    if (deg % 90 === 0) continue;
    const a = deg * Math.PI / 180 - Math.PI / 2;
    ctx.save();
    ctx.translate(innerR * 0.84 * Math.cos(a), innerR * 0.84 * Math.sin(a));
    ctx.rotate(deg * Math.PI / 180);
    ctx.font = `400 ${{Math.round(innerR * 0.11)}}px Roboto, sans-serif`;
    ctx.fillStyle = style.deg;
    ctx.fillText(String(deg), 0, 0);
    ctx.restore();
  }}
  ctx.restore();

  // Fixed needle
  ctx.save();
  ctx.translate(cx, cy);
  const nL = innerR * 0.64, nW = nL * 0.13;
  ctx.beginPath(); ctx.moveTo(0, -nL); ctx.lineTo(-nW, 0); ctx.lineTo(nW, 0); ctx.closePath();
  ctx.fillStyle = "#E53935"; ctx.fill();
  ctx.beginPath(); ctx.moveTo(0, nL); ctx.lineTo(-nW, 0); ctx.lineTo(nW, 0); ctx.closePath();
  ctx.fillStyle = style.south; ctx.fill();
  ctx.beginPath(); ctx.arc(0, 0, nW * 0.82, 0, Math.PI * 2);
  ctx.fillStyle = style.dot; ctx.fill();
  ctx.beginPath(); ctx.arc(0, 0, nW * 0.4, 0, Math.PI * 2);
  ctx.fillStyle = style.inner === "transparent" ? "#111122" : style.inner; ctx.fill();
  ctx.restore();
}}

function cardinal(deg) {{
  const dirs = ["N","NE","E","SE","S","SW","W","NW"];
  return dirs[Math.round((((deg % 360) + 360) % 360) / 45) % 8];
}}

const SCENES = [
  ["scene1", 0.0, 3.0],
  ["scene2", 3.0, 7.0],
  ["scene3", 7.0, 11.0],
  ["scene4", 11.0, 15.0],
  ["scene5", 15.0, 17.0],
  ["scene6", 17.0, 20.01]
];
const CUTS = [3.0, 7.0, 11.0, 15.0, 17.0];

window.renderFrame = function(t) {{
  // Active scene toggle (display: none for inactive)
  for (const [id, a, b] of SCENES) {{
    document.getElementById(id).style.display = (t >= a && t < b) ? "flex" : "none";
  }}

  // Clean dip-through-navy transition around every beat cut
  let dipAlpha = 0;
  for (const c of CUTS) {{
    const d = Math.abs(t - c);
    if (d < 0.14) {{
      dipAlpha = Math.max(dipAlpha, 1 - d / 0.14);
    }}
  }}
  document.getElementById("dip").style.opacity = dipAlpha.toFixed(3);
  document.getElementById("bgGrid").style.transform = `translate(${{-(t * 14) % 64}}px, ${{(t * 8) % 64}}px)`;

  // SCENE 1: HOOK (0.0 - 3.0s)
  if (t < 3.0) {{
    const pIcon = easeOutBack(prog(t, 0.0, 0.65));
    document.getElementById("hookIcon").style.transform = `scale(${{0.7 + 0.3 * pIcon}})`;
    const needleAngle = (1 - elasticOut(prog(t, 0.12, 1.35))) * -215;
    drawHookIcon(needleAngle);

    // Expanding radar rings
    ["r1", "r2", "r3"].forEach((id, idx) => {{
      const p = ((t * 0.6 + idx * 0.33) % 1);
      const el = document.getElementById(id);
      el.style.transform = `scale(${{0.65 + p * 0.9}})`;
      el.style.opacity = ((1 - p) * 0.42).toFixed(3);
    }});

    const pTitle = easeOutCubic(prog(t, 0.45, 1.0));
    const titleEl = document.getElementById("hookTitle");
    titleEl.style.opacity = pTitle.toFixed(3);
    titleEl.style.transform = `translateY(${{(1 - pTitle) * 28}}px)`;

    const pSub = easeOutCubic(prog(t, 0.8, 1.3));
    const subEl = document.getElementById("hookSub");
    subEl.style.opacity = pSub.toFixed(3);
    subEl.style.transform = `translateY(${{(1 - pSub) * 18}}px)`;
  }}

  // SCENE 2: 7 COMPASS MODES (3.0 - 7.0s)
  if (t >= 3.0 && t < 7.0) {{
    const lt = t - 3.0;
    const pIn = easeOutCubic(prog(lt, 0.0, 0.55));
    document.getElementById("s2Phone").style.transform = `translateX(${{(1 - pIn) * -60}}px)`;
    document.getElementById("s2Phone").style.opacity = pIn.toFixed(3);
    document.getElementById("s2Copy").style.transform = `translateX(${{(1 - pIn) * 48}}px)`;
    document.getElementById("s2Copy").style.opacity = pIn.toFixed(3);

    let modeName = "Standard", activeIdx = 2, hdg = 24, bg = "#000000", showMap = false, footerBg = "#111123", place = "San Francisco, California";
    let style = {{
      ring: "#888888", inner: "#1A1A1A", tick: "#888888", majTick: "#CCCCCC",
      lbl: "#FFFFFF", nCol: "#E53935", deg: "#999999", south: "#E0E0E0", dot: "#BBBBBB",
      ringW: 0.07, star: true, transparent: false, arrowOnly: false
    }};
    if (lt < 1.0) {{
      hdg = 24 + lt * 22;
    }} else if (lt < 2.0) {{
      modeName = "Map"; activeIdx = 6; showMap = true; hdg = 315 + (lt - 1.0) * 12;
      place = "Market St, San Francisco";
      style = {{
        ring: "rgba(0,0,0,0.45)", inner: "transparent", tick: "#EEEEEE", majTick: "#FFFFFF",
        lbl: "#FFFFFF", nCol: "#FF3B30", deg: "#F0F0F0", south: "#42A5F5", dot: "#FFFFFF",
        ringW: 0.12, star: false, transparent: true, arrowOnly: false
      }};
    }} else if (lt < 3.0) {{
      modeName = "Night"; activeIdx = 4; footerBg = "#000000"; hdg = 180 + (lt - 2.0) * 15;
      place = "Night Vision Low-Light Mode";
      style = {{
        ring: "#882222", inner: "#0A0000", tick: "#993333", majTick: "#CC3333",
        lbl: "#CC3333", nCol: "#CC3333", deg: "#993333", south: "#888888", dot: "#CC3333",
        ringW: 0.06, star: false, transparent: false, arrowOnly: false
      }};
    }} else {{
      modeName = "Digital"; activeIdx = 1; hdg = 42 + (lt - 3.0) * 14;
      place = "Bold Directional Arrow";
      style = {{ ...style, arrowOnly: true }};
    }}

    document.getElementById("s2MapSvg").style.display = showMap ? "block" : "none";
    document.getElementById("s2DialBg").style.background = bg;
    document.getElementById("s2Footer").style.background = footerBg;
    document.getElementById("s2Place").textContent = place;
    document.getElementById("s2Deg").textContent = String(Math.round(hdg) % 360);
    document.getElementById("s2Card").textContent = cardinal(hdg);
    document.getElementById("s2Ut").textContent = String(46 + Math.round(Math.sin(lt * 3) * 2));
    drawCompass("s2Dial", hdg, style);

    MODES.forEach((m, i) => {{
      const chip = document.getElementById("mchip-" + i);
      const isLit = (i === activeIdx);
      const litOrder = [2, 6, 4, 1];
      const step = Math.floor(lt);
      const isSeen = litOrder.slice(0, step).includes(i);
      chip.className = "mchip" + (isLit ? " lit" : (isSeen ? " seen" : ""));
      const pEl = document.getElementById("pmode-" + i);
      pEl.className = "p-mode" + (isLit ? " on" : "");
    }});
  }}

  // SCENE 3: SPIRIT LEVEL (7.0 - 11.0s)
  if (t >= 7.0 && t < 11.0) {{
    const lt = t - 7.0;
    const pIn = easeOutCubic(prog(lt, 0.0, 0.5));
    document.getElementById("s3Copy").style.opacity = pIn.toFixed(3);
    document.getElementById("s3Copy").style.transform = `translateX(${{(1 - pIn) * -42}}px)`;
    document.getElementById("s3Phone").style.opacity = pIn.toFixed(3);
    document.getElementById("s3Phone").style.transform = `translateX(${{(1 - pIn) * 52}}px)`;

    // Bubble glides from tilted -> dead-center level right at lt=2.0 (beat 18 = 9.0s)
    const pGlide = easeInOutCubic(prog(lt, 0.3, 2.0));
    const pitch = (1 - pGlide) * 6.4 + pGlide * 0.2;
    const roll = (1 - pGlide) * -4.8 + pGlide * -0.1;
    const total = Math.sqrt(pitch * pitch + roll * roll);
    const isLevel = total < 1.5;
    const col = isLevel ? "#4CAF50" : "#FFA726";

    document.getElementById("s3Pitch").textContent = `${{pitch.toFixed(1)}}°`;
    document.getElementById("s3Roll").textContent = `${{roll.toFixed(1)}}°`;
    document.getElementById("s3Total").textContent = `${{total.toFixed(1)}}°`;
    document.getElementById("s3Total").style.color = col;
    document.getElementById("s3Desc").textContent = isLevel ? "Level" : "Slightly tilted";
    document.getElementById("s3Desc").style.color = col;
    document.getElementById("s3Outer").style.borderColor = col;
    document.getElementById("s3CenterRing").style.borderColor = isLevel ? "rgba(76,175,80,0.85)" : "rgba(255,167,38,0.65)";
    document.getElementById("s3TotalCard").style.borderColor = isLevel ? "rgba(76,175,80,0.55)" : "rgba(255,167,38,0.45)";

    const bubble = document.getElementById("s3Bubble");
    const dx = roll * 11;
    const dy = -pitch * 11;
    bubble.style.transform = `translate(${{dx}}px, ${{dy}}px)`;
    bubble.style.background = col;
    bubble.style.boxShadow = isLevel ? "0 0 30px rgba(76,175,80,0.9)" : "0 0 22px rgba(255,167,38,0.75)";

    const pLock = prog(lt, 1.95, 2.35);
    document.getElementById("s3Banner").style.opacity = easeOutCubic(pLock).toFixed(3);
    document.getElementById("s3Banner").style.transform = `scale(${{0.92 + 0.08 * easeOutBack(pLock)}})`;

    const pRip = prog(lt, 1.98, 2.75);
    const rip = document.getElementById("s3Ripple");
    rip.style.transform = `scale(${{0.9 + pRip * 0.45}})`;
    rip.style.opacity = (pRip > 0 && pRip < 1 ? (1 - pRip) * 0.75 : 0).toFixed(3);
  }}

  // SCENE 4: WEATHER & GPS (11.0 - 15.0s)
  if (t >= 11.0 && t < 15.0) {{
    const lt = t - 11.0;
    const pH = easeOutCubic(prog(lt, 0.0, 0.45));
    document.getElementById("s4Header").style.opacity = pH.toFixed(3);
    document.getElementById("s4Header").style.transform = `translateY(${{(1 - pH) * 20}}px)`;

    const pW = easeOutCubic(prog(lt, 0.1, 0.65));
    document.getElementById("s4Weather").style.opacity = pW.toFixed(3);
    document.getElementById("s4Weather").style.transform = `translateY(${{(1 - pW) * 54}}px)`;

    const pG = easeOutCubic(prog(lt, 0.25, 0.8));
    document.getElementById("s4Gps").style.opacity = pG.toFixed(3);
    document.getElementById("s4Gps").style.transform = `translateY(${{(1 - pG) * 54}}px)`;

    // Draw 24-hour weather chart left to right
    const pChart = easeInOutCubic(prog(lt, 0.55, 2.2));
    document.getElementById("s4ChartLine").style.strokeDashoffset = (420 * (1 - pChart)).toFixed(1);
    document.getElementById("s4ChartArea").style.opacity = pChart.toFixed(3);

    // Cycle coordinate formats every 1.0s on beat
    const fmtIdx = Math.min(3, Math.floor(lt));
    document.getElementById("s4FmtBadge").textContent = COORD_FORMATS[fmtIdx][0];
    document.getElementById("s4Coords").textContent = COORD_FORMATS[fmtIdx][1];

    // Gentle pin pulse
    const pulse = 20 + Math.sin(lt * 6) * 6;
    document.getElementById("s4PinRing").setAttribute("r", pulse.toFixed(1));
  }}

  // SCENE 5: 12 LANGUAGES (15.0 - 17.0s)
  if (t >= 15.0 && t < 17.0) {{
    const lt = t - 15.0;
    const pT = easeOutCubic(prog(lt, 0.0, 0.35));
    document.getElementById("s5Title").style.opacity = pT.toFixed(3);
    document.getElementById("s5Sub").style.opacity = pT.toFixed(3);
    LANGS.forEach((_, i) => {{
      const start = 0.1 + i * 0.075;
      const p = easeOutBack(prog(lt, start, start + 0.34));
      const el = document.getElementById("lang-" + i);
      el.style.opacity = clamp(prog(lt, start, start + 0.22)).toFixed(3);
      el.style.transform = `translateY(${{(1 - p) * 24}}px) scale(${{0.9 + 0.1 * p}})`;
    }});
  }}

  // SCENE 6: OUTRO (17.0 - 20.0s)
  if (t >= 17.0) {{
    const lt = t - 17.0;
    const pI = easeOutBack(prog(lt, 0.0, 0.55));
    document.getElementById("outroIcon").style.transform = `scale(${{0.78 + 0.22 * pI}})`;
    document.getElementById("outroIcon").style.opacity = clamp(prog(lt, 0.0, 0.35)).toFixed(3);

    const pT = easeOutCubic(prog(lt, 0.2, 0.65));
    document.getElementById("outroTitle").style.opacity = pT.toFixed(3);
    document.getElementById("outroTag").style.opacity = pT.toFixed(3);

    const pP = easeOutCubic(prog(lt, 0.4, 0.85));
    document.getElementById("outroPills").style.opacity = pP.toFixed(3);
    document.getElementById("outroPills").style.transform = `translateY(${{(1 - pP) * 18}}px)`;

    const pC = easeOutBack(prog(lt, 0.6, 1.05));
    document.getElementById("outroCta").style.opacity = clamp(prog(lt, 0.6, 0.9)).toFixed(3);
    document.getElementById("outroCta").style.transform = `scale(${{0.88 + 0.12 * pC}})`;

    document.getElementById("or1").style.transform = `scale(${{1 + Math.sin(lt * 2.2) * 0.04}})`;
    document.getElementById("or2").style.transform = `scale(${{1 + Math.cos(lt * 1.8) * 0.03}})`;
  }}
}};

window.renderFrame(0);
</script>
</body>
</html>
"""

out = ROOT / "brag-output/work/video.html"
out.write_text(HTML, encoding="utf-8")
print(f"Wrote {out} ({len(HTML)} bytes)")
