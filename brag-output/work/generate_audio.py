import math
import wave
import numpy as np

SR = 48000
DURATION = 20.0
N = int(SR * DURATION)
BPM = 120.0
BEAT = 60.0 / BPM  # 0.5s exact = 15 frames at 30fps

rng = np.random.default_rng(42)


def midi_to_freq(m: float) -> float:
    return 440.0 * (2.0 ** ((m - 69.0) / 12.0))


def add_stereo(buf: np.ndarray, sig: np.ndarray, start_s: float, pan: float = 0.0, gain: float = 1.0):
    i0 = int(round(start_s * SR))
    if i0 >= N:
        return
    i1 = min(N, i0 + len(sig))
    if i1 <= i0:
        return
    seg = sig[: i1 - i0] * gain
    gl = math.cos((pan + 1.0) * math.pi * 0.25)
    gr = math.sin((pan + 1.0) * math.pi * 0.25)
    buf[i0:i1, 0] += seg * gl
    buf[i0:i1, 1] += seg * gr


def synth_kick(dur=0.28):
    t = np.arange(int(dur * SR)) / SR
    freq = 44.0 + 115.0 * np.exp(-t * 28.0)
    phase = 2.0 * np.pi * np.cumsum(freq) / SR
    env = np.exp(-t * 10.5) * (1.0 - np.exp(-t * 450.0))
    return np.tanh(1.5 * np.sin(phase)) * env * 0.72


def synth_hat(dur=0.075, bright=1.0):
    t = np.arange(int(dur * SR)) / SR
    noise = rng.standard_normal(len(t))
    # Simple 2-stage highpass via differentiation
    hp = np.diff(noise, prepend=0.0)
    hp = np.diff(hp, prepend=0.0)
    env = np.exp(-t * (48.0 / bright)) * (1.0 - np.exp(-t * 900.0))
    return hp * env * 0.08


def synth_click(freq=1400.0, dur=0.045):
    t = np.arange(int(dur * SR)) / SR
    sig = np.sin(2.0 * np.pi * freq * t) + 0.35 * np.sin(2.0 * np.pi * freq * 2.02 * t)
    env = np.exp(-t * 85.0) * (1.0 - np.exp(-t * 1200.0))
    return sig * env * 0.22


def synth_bell(midi_note: float, dur=1.4):
    t = np.arange(int(dur * SR)) / SR
    f = midi_to_freq(midi_note)
    sig = (
        np.sin(2.0 * np.pi * f * t) * np.exp(-t * 2.6)
        + 0.38 * np.sin(2.0 * np.pi * f * 2.0 * t) * np.exp(-t * 4.5)
        + 0.14 * np.sin(2.0 * np.pi * f * 3.0 * t) * np.exp(-t * 7.2)
    )
    attack = 1.0 - np.exp(-t * 220.0)
    return sig * attack * 0.35


def synth_pluck(midi_note: float, dur=0.42):
    t = np.arange(int(dur * SR)) / SR
    f = midi_to_freq(midi_note)
    sig = (
        np.sin(2.0 * np.pi * f * t)
        + 0.42 * np.sin(2.0 * np.pi * f * 2.0 * t) * np.exp(-t * 10.0)
        + 0.18 * np.sin(2.0 * np.pi * f * 3.0 * t) * np.exp(-t * 18.0)
    )
    env = np.exp(-t * 7.5) * (1.0 - np.exp(-t * 320.0))
    return sig * env * 0.22


def synth_whoosh(dur=0.62, peak_ratio=0.62):
    n = int(dur * SR)
    t = np.arange(n) / SR
    noise = rng.standard_normal(n)
    # Soft bandpass moving from low -> mid -> low using simple moving avg + diff
    out = np.zeros(n)
    # Generate smooth resonant noise sweep
    freq_sweep = 160.0 + 980.0 * np.sin(np.pi * np.clip(t / dur, 0, 1)) ** 1.6
    # Modulate noise smoothly via FFT band shaping per small block
    hop = 512
    win = np.hanning(1024)
    freqs = np.fft.rfftfreq(1024, 1.0 / SR)
    for start in range(0, n - 1024, hop):
        center_f = freq_sweep[start + 512]
        seg = noise[start : start + 1024] * win
        spec = np.fft.rfft(seg)
        bw = center_f * 0.55 + 80.0
        gain_f = np.exp(-0.5 * ((freqs - center_f) / bw) ** 2)
        out[start : start + 1024] += np.fft.irfft(spec * gain_f, 1024) * win
    norm = np.max(np.abs(out)) + 1e-6
    out /= norm
    # Smooth asymmetric swell peaking around peak_ratio
    u = t / dur
    env = np.where(u < peak_ratio, (u / peak_ratio) ** 2.0, ((1.0 - u) / (1.0 - peak_ratio)) ** 2.2)
    return out * env * 0.20


def synth_pad_chord(midi_notes, dur, fade_in=0.35, fade_out=0.65):
    n = int(dur * SR)
    t = np.arange(n) / SR
    sig_l = np.zeros(n)
    sig_r = np.zeros(n)
    for idx, m in enumerate(midi_notes):
        f = midi_to_freq(m)
        det = 0.0028 * ((idx % 2) * 2 - 1)
        ph_l = 2.0 * np.pi * f * (1.0 + det) * t + idx * 0.9
        ph_r = 2.0 * np.pi * f * (1.0 - det) * t + idx * 1.4
        # Warm analog blend: fundamental + gentle 2nd + soft 3rd
        voice_l = np.sin(ph_l) + 0.20 * np.sin(2.0 * ph_l) + 0.06 * np.sin(3.0 * ph_l)
        voice_r = np.sin(ph_r) + 0.20 * np.sin(2.0 * ph_r) + 0.06 * np.sin(3.0 * ph_r)
        # Slow subtle tremolo breathing
        lfo = 0.9 + 0.1 * np.sin(2.0 * np.pi * (0.25 + 0.07 * idx) * t)
        sig_l += voice_l * lfo
        sig_r += voice_r * lfo
    norm = len(midi_notes) * 1.2
    sig_l /= norm
    sig_r /= norm
    env = np.ones(n)
    fi = min(int(fade_in * SR), n // 2)
    fo = min(int(fade_out * SR), n // 2)
    if fi > 0:
        env[:fi] = np.sin(np.linspace(0, np.pi * 0.5, fi)) ** 2
    if fo > 0:
        env[-fo:] = np.cos(np.linspace(0, np.pi * 0.5, fo)) ** 2
    return np.stack([sig_l * env, sig_r * env], axis=1)


def apply_stereo_delay(buf: np.ndarray, delay_s=0.375, feedback=0.32, wet=0.22):
    d = int(round(delay_s * SR))
    out = np.zeros_like(buf)
    cur = buf.copy()
    g = wet
    for tap in range(1, 5):
        shift = d * tap
        if shift >= N:
            break
        # Ping-pong swap per tap
        if tap % 2 == 1:
            out[shift:, 0] += cur[: N - shift, 1] * g
            out[shift:, 1] += cur[: N - shift, 0] * g
        else:
            out[shift:, 0] += cur[: N - shift, 0] * g
            out[shift:, 1] += cur[: N - shift, 1] * g
        g *= feedback
    return buf + out


def main():
    pad = np.zeros((N, 2), dtype=np.float64)
    bass = np.zeros((N, 2), dtype=np.float64)
    arp = np.zeros((N, 2), dtype=np.float64)
    drums = np.zeros((N, 2), dtype=np.float64)
    sfx = np.zeros((N, 2), dtype=np.float64)

    # Chord progression (5 sections x 4.0s = 20.0s exact)
    chords = [
        (0.0, 4.4, [50, 57, 62, 65, 69]),   # Dm9/add
        (4.0, 4.4, [46, 53, 58, 62, 69]),   # Bbmaj7
        (8.0, 4.4, [41, 48, 53, 60, 64]),   # Fmaj7
        (12.0, 4.4, [48, 55, 60, 64, 67]),  # C
        (16.0, 4.0, [50, 57, 62, 65, 69]),  # Dm resolve
    ]
    for start, dur, notes in chords:
        i0 = int(start * SR)
        chord_buf = synth_pad_chord(notes, dur, fade_in=0.45, fade_out=0.85 if start < 16 else 1.4)
        i1 = min(N, i0 + len(chord_buf))
        pad[i0:i1] += chord_buf[: i1 - i0] * 0.42

    # Warm sub bass pulse following chord roots
    roots = [
        (0.0, 4.0, 38),  # D2
        (4.0, 4.0, 34),  # Bb1
        (8.0, 4.0, 41),  # F2
        (12.0, 4.0, 36), # C2
        (16.0, 4.0, 38), # D2
    ]
    t_full = np.arange(N) / SR
    for start, dur, root_midi in roots:
        i0, i1 = int(start * SR), min(N, int((start + dur) * SR))
        t = np.arange(i1 - i0) / SR
        f = midi_to_freq(root_midi)
        sub = np.sin(2.0 * np.pi * f * t) + 0.2 * np.sin(2.0 * np.pi * f * 2.0 * t)
        env = np.minimum(t / 0.08, 1.0) * np.minimum((dur - t) / 0.15, 1.0)
        if start == 16.0:
            env *= np.cos(np.clip(t / dur, 0, 1) * np.pi * 0.5) ** 1.3
        bass[i0:i1, 0] += sub * env * 0.24
        bass[i0:i1, 1] += sub * env * 0.24

    # Kick & subtle sidechain envelope
    kick_wav = synth_kick()
    hat_wav = synth_hat()
    sidechain = np.ones(N, dtype=np.float64)

    for b in range(40):
        tb = b * BEAT
        # Soft opening hit on beat 0 & 2, groove beats 6-33, resolve beat 34
        if b in (0, 2, 34):
            add_stereo(drums, kick_wav, tb, pan=0.0, gain=0.62 if b < 34 else 0.72)
        elif 6 <= b <= 33:
            add_stereo(drums, kick_wav, tb, pan=0.0, gain=0.72 if b % 4 == 0 else 0.54)
            # Off-beat hat
            if b <= 32:
                add_stereo(drums, hat_wav, tb + 0.25, pan=0.22 if b % 2 == 0 else -0.22, gain=0.85)
        # Gentle sidechain ducking on active kicks
        if b in (0, 2, 34) or (6 <= b <= 33):
            i0 = int(tb * SR)
            sc_len = min(int(0.28 * SR), N - i0)
            if sc_len > 0:
                sc_t = np.arange(sc_len) / SR
                duck = 1.0 - 0.34 * np.exp(-sc_t * 14.0)
                sidechain[i0 : i0 + sc_len] = np.minimum(sidechain[i0 : i0 + sc_len], duck)

    # Melodic arpeggio (D minor / F major, 8th notes from beat 6 to 33)
    arp_patterns = {
        0: [62, 65, 69, 74, 69, 65, 72, 69],  # Dm
        1: [58, 62, 65, 69, 65, 62, 70, 69],  # Bbmaj7
        2: [60, 65, 69, 72, 69, 65, 74, 72],  # Fmaj7
        3: [60, 64, 67, 72, 67, 64, 74, 72],  # C
    }
    for b in range(6, 34):
        sec = (b - 6) // 8
        pat = arp_patterns[sec % 4]
        for sub_idx in range(2):
            t_note = b * BEAT + sub_idx * 0.25
            note = pat[(b * 2 + sub_idx) % len(pat)]
            gain = 0.58 if b < 22 else 0.72
            pan = -0.35 if sub_idx == 0 else 0.35
            add_stereo(arp, synth_pluck(note), t_note, pan=pan, gain=gain)

    arp = apply_stereo_delay(arp, delay_s=0.375, feedback=0.30, wet=0.28)
    pad = pad * sidechain[:, None]

    # Beat-synced transition whooshes
    for cut_beat in (6, 14, 22, 30, 34):
        t_cut = cut_beat * BEAT
        add_stereo(sfx, synth_whoosh(dur=0.62, peak_ratio=0.62), max(0.0, t_cut - 0.38), pan=0.0, gain=0.95)

    # Hero SFX: Compass North lock ping (Beat 2 = 1.0s)
    add_stereo(sfx, synth_bell(86, dur=1.2), 1.0, pan=0.0, gain=0.55)
    add_stereo(sfx, synth_bell(81, dur=1.0), 1.0, pan=0.15, gain=0.30)

    # Mode switch subtle compass ticks (Beats 8, 10, 12)
    for b, freq in [(8, 1320), (10, 1480), (12, 1660)]:
        add_stereo(sfx, synth_click(freq), b * BEAT, pan=-0.12, gain=0.65)

    # Spirit Level "Perfectly Level!" chime (Beat 18 = 9.0s, F major triad sparkle)
    for offset, note, pan in [(0.0, 77, -0.2), (0.04, 81, 0.0), (0.08, 84, 0.2), (0.14, 89, 0.0)]:
        add_stereo(sfx, synth_bell(note, dur=1.35), 9.0 + offset, pan=pan, gain=0.45)

    # Coordinate format flip ticks (Beats 24, 26, 28)
    for b, freq in [(24, 1250), (26, 1400), (28, 1580)]:
        add_stereo(sfx, synth_click(freq), b * BEAT, pan=0.22, gain=0.60)

    # 12 Languages rapid shimmer rise (Beats 30..33.5)
    lang_notes = [74, 76, 77, 79, 81, 84, 86, 88]
    for i, note in enumerate(lang_notes):
        t_n = 15.0 + i * 0.22
        add_stereo(sfx, synth_pluck(note, dur=0.36), t_n, pan=-0.5 + i * 0.14, gain=0.48)

    # Outro resolving bell (Beat 34 = 17.0s)
    for offset, note, pan in [(0.0, 62, -0.15), (0.03, 69, 0.15), (0.06, 74, 0.0), (0.12, 81, 0.0)]:
        add_stereo(sfx, synth_bell(note, dur=2.6), 17.0 + offset, pan=pan, gain=0.46)

    mix = pad + bass + arp + drums + sfx

    # Gentle master fade-out over final 0.55s
    fade_n = int(0.55 * SR)
    mix[-fade_n:] *= np.linspace(1.0, 0.0, fade_n)[:, None] ** 1.6

    # Soft limiting + normalize to -1.0 dBFS
    mix = np.tanh(mix * 1.15)
    peak = np.max(np.abs(mix)) + 1e-8
    mix = mix / peak * (10.0 ** (-1.0 / 20.0))

    pcm = np.clip(mix * 32767.0, -32768, 32767).astype(np.int16)
    out_path = "brag-output/work/audio.wav"
    with wave.open(out_path, "wb") as wf:
        wf.setnchannels(2)
        wf.setsampwidth(2)
        wf.setframerate(SR)
        wf.writeframes(pcm.tobytes())
    print(f"Saved {out_path} ({DURATION:.1f}s, {SR}Hz stereo, peak={peak:.3f})")


if __name__ == "__main__":
    main()
