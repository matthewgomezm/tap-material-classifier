# Telling metal from plastic by sound

A MATLAB program that takes a recording of a pen tap and says whether the object is metal or plastic. It was a project for Signals and Systems (EEL 3135) at the FAMU-FSU College of Engineering, Summer 2026.

## How it works

1. Remove the DC offset and normalize the recording.
2. Take the FFT and compute the power spectral density, scaled so its peak is 1.
3. Add up the power from 0 to 4 kHz. Below 300 is metal, anything else is plastic.

Metal rings at a few sharp frequencies, so its total is low. Plastic spreads its energy out, so its total is high. Comparing only the loudest frequency didn't work, because the two materials overlapped.

## Results

| Set | Folder | Recordings | Metal total | Plastic total | Correct |
|---|---|---|---|---|---|
| Training | `Tests/` | 10 | 16 to 85 | 572 to 1493 | used to set the cutoff |
| Evaluation | `Eval/` | 20 | 21 to 65 | 618 to 1395 | 20 of 20 |

This is a small test: one metal water bottle and one plastic cutting board, recorded on a laptop in a quiet room.

## Run it

Open this folder in MATLAB, then:

- `analysis` asks for a file name, such as `Eval/Emetal1.mat`, then plots its spectrum and prints the predicted material.
- `record` records 5 seconds from your microphone and saves it as `Materialdata1.mat`, which you can pass to `analysis`.

Each `.mat` file holds one variable, `data`: 40,000 samples at 8 kHz.
