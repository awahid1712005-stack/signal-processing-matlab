# Signal Processing and Control Systems in MATLAB

MATLAB scripts from my undergraduate digital signal processing (DSP), signals and systems,
and control systems labs. They cover sampling, finite impulse response (FIR) and infinite
impulse response (IIR) filter design, frequency response analysis, signal characterisation,
pulse code modulation (PCM) and second-order system responses.

## Contents

| Folder | What it does |
|---|---|
| [`sampling-and-downsampling`](sampling-and-downsampling) | Records 5 s of audio at 22.05 kHz, or loads a WAV file, and downsamples by 2, 4, 6 and 8 to show aliasing |
| [`nulling-filters`](nulling-filters) | Designs second-order FIR nulling filters that remove the 0.44π and 0.7π components from a three-tone signal, cascades them, and checks the output amplitude and phase analytically |
| [`frequency-response`](frequency-response) | Magnitude and phase response of a 4-point moving averager, derived analytically, computed directly and with `freqz`, plus locating its spectral zeros |
| [`signal-analysis`](signal-analysis) | Ten test signals (sinusoids, damped sinusoid, sinc, square and triangle waves, decaying exponentials, a quasi-periodic sum), each classified as periodic or aperiodic and as energy or power signal, with power spectral density (PSD) from a periodogram and signal-to-noise ratio (SNR) analysis under added noise |
| [`pcm-quantization`](pcm-quantization) | 3-bit uniform quantisation, binary encoding and decoding of a sampled sinusoid, plotting the original, quantised and reconstructed signals |
| [`filter-design`](filter-design) | Open-ended lab: a low-pass filter for Fs = 8 kHz with a 1 kHz passband edge, 1.5 kHz stopband edge, 1 dB ripple and 40 dB attenuation. Designed as a minimum-order Chebyshev Type I IIR filter and as a 50th-order Hamming-window FIR filter, then tested on a 250 Hz tone corrupted by a 2.5 kHz interferer and noise |
| [`control-systems`](control-systems) | Symbolic transfer functions, an equivalent transfer function for a rotational gear train, and step responses of a standard second-order system while sweeping the natural frequency ωn and damping ratio ζ |

## How to run

Open MATLAB in the repository folder and run any script, for example:

```matlab
cd filter-design
chebyshev1_iir_lowpass
```

Requirements: MATLAB with the Signal Processing Toolbox. The control scripts also use the
Control System Toolbox and the Symbolic Math Toolbox, and `pcm-quantization` uses
`de2bi` and `bi2de` from the Communications Toolbox.

`downsample_wav_file.m` expects a mono or stereo file named `input.wav` in the same folder.
Audio recordings are not included in this repository.

## License

MIT. See [LICENSE](LICENSE).
