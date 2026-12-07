# SDR Trim  v1.7.4

**SDR Trim** is a Windows utility for converting, trimming and extracting frequencies from IQ recordings made with Software Defined Radio (SDR) hardware.

<img width="847" height="786" alt="Screenshot" src="https://github.com/user-attachments/assets/ecba06a4-e48a-4e39-a8c6-33dc4cd9cd7b" />


## Features

- **Format conversion** between SDRuno, SDR Connect, Perseus, Jaguar, SDR#, SDR Console and HDSDR/Winrad formats
- **Trimming** - cut a recording to a start/end time
- **DDC (Digital Down-Conversion)** - extract a station from a wideband recording, shift it to baseband and decimate to a narrower bandwidth (Kaiser-windowed FIR filter with polyphase rational resampler)
- **Large file support** - RF64 output (SDR#, SDR Console and HDSDR are always a single RF64 file) and automatic 4 GB splitting for SDRuno, Perseus and Jaguar, with seamless joins between parts
- **Batch queue** - queue multiple jobs and run them in sequence, with Pause and Cancel
- **Auto-detect** - the input format is identified automatically
- **Sequence handling** - consecutive recording files can be joined into one output
- **Progress and ETA** - progress bar with completion indicator

## Supported Formats

| Format | Extension | Notes |
|--------|-----------|-------|
| SDRuno | `.wav` | |
| SDR Connect | `.wav` | |
| Perseus | `.wav` | Fixed rates: 125k, 250k, 500k, 1M, 2M |
| Jaguar | `.wav` | 1.6 MHz / 2 MHz; other rates are resampled to 1.6 MHz. DDC offers 1.6 / 2 MHz only |
| SDR# | `.wav` | Always one RF64 file |
| SDR Console | `.wav` | Always one RF64 file |
| HDSDR / Winrad | `.wav` | Always one RF64 file |

A full-file conversion cannot use the same output format as the input. Trimming or DDC can. See the manual for details.

An optional **Label** is added to the end of the output filename, so the start of the name stays in the format other programs read the frequency and time from.

## Requirements

- Windows 7 or later (64-bit)
- No installation required - single executable

## Building from Source

Requires MinGW-w64 (MSYS2 recommended, or cross-compile from Linux).

```bash
x86_64-w64-mingw32-windres sdrtrim.rc -O coff -o sdrtrim_res.o
x86_64-w64-mingw32-gcc -O2 -mwindows -municode -o sdrtrim.exe sdrtrim.c sdrtrim_res.o \
    -lcomctl32 -lcomdlg32 -lshlwapi -luuid -lole32 -luxtheme -lwinmm -lmsimg32
```

Or simply run `make`.

`sdrtrim.rc` and `sdrtrim.ico` provide the application icon and the manifest for themed controls. Compiled files (`.exe`, `.o`, `.res`) are not stored in this repository.

## Usage

Launch `sdrtrim.exe`. See the user manual (`sdr_trim_manual_v1.7.4.docx`) for full documentation.

### Quick start

1. Click **Browse** (or drag and drop) to select an input file - the format is detected automatically
2. Set the **Output Folder** and output format
3. Choose a mode: full file, trim, or DDC
4. Click **Run**

For multiple files, use **Add to Batch** to queue jobs, then run the batch.

## DDC Notes

The DDC stage performs:
1. Complex frequency shift (phase oscillator)
2. FIR low-pass filter and integer decimation
3. Polyphase rational resampler to reach standard output sample rates

## License

See [LICENSE](LICENSE) for terms.
