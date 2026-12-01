# SDR Trim

**SDR Trim** is a Windows utility for converting, trimming, and extracting frequencies from IQ recordings made with Software Defined Radio (SDR) hardware.

## Features

- **Format conversion** between Linrad, WavViewDX, SDRuno WAV, SDR Connect WAV, Perseus, Jaguar, and SDR# formats
- **Trimming** — cut recordings to a start/end time without re-encoding
- **DDC (Digital Down-Conversion)** — shift a station within a wideband recording to baseband and decimate to a narrower bandwidth, using a Kaiser-windowed FIR filter with polyphase rational resampler
- **Batch queue** — queue multiple jobs and run them in sequence
- **Auto-detect** — automatically identifies input file format
- **Playback compatibility** — output confirmed working in HDSDR, WavViewDX, SDRuno, and SDR Connect

## Supported Formats

| Format | Extension | Notes |
|--------|-----------|-------|
| Linrad | `.raw` | Explicit header layout |
| WavViewDX | `.wav` | |
| SDRuno | `.wav` | |
| SDR Connect | `.wav` | |
| Perseus | `.sdr` | |
| Jaguar | `.wav` | |
| SDR# | `.wav` | |

## Requirements

- Windows (32-bit or 64-bit)
- No installation required — single executable

## Building from Source

Requires MinGW-w64 (MSYS2 recommended).

```bash
gcc -O2 -o sdrtrim.exe sdrtrim.c -lole32 -lcomctl32 -lcomdlg32 -mwindows
```

## Usage

Launch `sdrtrim.exe`.

### Quick start

1. Click **Browse** to select an input file — format is detected automatically
2. Set the **Output Folder**
3. Choose **Mode** (Convert, Trim, or DDC)
4. Click **Run**

For multiple files, use **Add to Batch** to queue jobs, then **Run**.

## DDC Notes

The DDC stage performs:
1. Complex frequency shift (phase oscillator)
2. FIR low-pass filter and integer decimation
3. Polyphase rational resampler to reach standard output sample rates (e.g. 250 kHz → 100 kHz)

Output sample rates supported by DDC depend on the input sample rate and the decimation factor selected.

## License

See [LICENSE](LICENSE) for terms.

