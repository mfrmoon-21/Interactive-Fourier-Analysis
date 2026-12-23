# Interactive Fourier Analysis

A MATLAB App Designer tool for exploring Fourier series and Fourier transforms: choose or define a signal, view its spectrum, and watch it being rebuilt from its frequency components.

## Features

- **Periodic signals:** sine, square, triangle, sawtooth, or your own function
- **Aperiodic pulses:** rectangular, Gaussian, or your own pulse
- **Spectra:** magnitude and phase plots
- **Reconstruction:** by number of harmonics (periodic) or cutoff frequency (aperiodic)
- **Metrics:** reconstruction error against harmonic count, and spectral energy against cutoff frequency

## Requirements

- MATLAB with App Designer
- Signal Processing Toolbox (`square`, `sawtooth`, `rectangularPulse` may also need Symbolic Math Toolbox, depending on your release)

## Getting started

```bash
git clone https://github.com/mfrmoon-21/Interactive-Fourier-Analysis.git
```

In MATLAB, set the current folder to the repository root, then run:

```matlab
addpath(genpath(pwd))
fourier_analysis_app_2    % dark theme
fourier_analysis_app      % default theme
```

## Custom signal input

Write segments as `expression, upper_limit;` using `tau` for time and `T` for period or width.

| Type | Example | Result |
|---|---|---|
| Periodic | `1, T/2; -1, T;` | Square wave |
| Periodic | `tau/T, T;` | Sawtooth ramp |
| Aperiodic | `0, -T; 1 - abs(tau)/T, T;` | Triangular pulse |

> **Note:** custom expressions are executed with `eval`, so only enter input you trust.

## Project structure

```
app/             App Designer apps
core/signals/    Signal generators and input parsers
core/fourier/    FFT analysis and reconstruction
core/metrics/    Error and spectral energy calculations
visualization/   Plotting helpers
tests/           Example and test scripts
```

To try the functions without the app, run `addpath(genpath(pwd))` and then run a section of `tests/test_scripts.m`.

## Note on the THD plot

The value labelled THD is the relative RMS error between the original and reconstructed signals, not total harmonic distortion in the strict sense.
