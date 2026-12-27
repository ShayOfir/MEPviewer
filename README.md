# MEPviewer
A MATLAB app for inspecting motor-evoked potentials (MEPs)

This repository contains a MATLAB app for inspecting MEPs and extracting their features from EMG recordings exported from LabChart.

## Try it with the demo recording

`demo/results/demo01/demo01_left_hand.mat` is a synthetic recording. Its signals are computed by `demo/make_demo_data.m`, and none of them come from a participant. It has the same structure as a LabChart export and holds 20 trials in 2 blocks:

- The left-hand channel (`FDI_left`) contains an MEP in every trial except 3 and 7. The second block has larger MEPs than the first.
- Trial 15 has muscle activity before stimulation, so you can try moving its baseline window.

To open it in the app, start MATLAB in the repository folder and run:

```matlab
addpath(pwd)
cd demo
MEP_viewer2
```

The app reads recordings from the `results` folder inside the current folder, arranged as `results/<participant>/<recording>.mat`. It saves your manual settings as CSV files next to the recording.

To check the calculation without the app, run `check_demo`. It analyses every trial with the default settings and compares the results with `demo/expected_output.csv`. The code gives an onset for every trial, including those without an MEP, so inspect each trial before using its values.

The code uses functions from the Signal Processing, Image Processing, and Statistics and Machine Learning Toolboxes.

## Authors

- Jason Friedman wrote the app.
- Shay Ofir-Geva revised it, following comments by Orit Wonderman Bar Sela.

## Data

The de-identified data underlying the paper's results are available on Zenodo: https://doi.org/10.5281/zenodo.25697779

## Third-party code and methods

- MEP offset detection is adapted from the TMS Analysis Toolbox: Cunningham D, Zhang B, Cahn A. Transcranial Magnetic Stimulation (TMS) Analysis Toolbox: A user friendly open source software for basic and advanced analysis and data sharing of TMS related outcomes. Brain Stimul. 2021;14(6):1641–1642. https://doi.org/10.1016/j.brs.2021.10.171
- `MEP_viewer2.mlapp.txt` is the source code of that toolbox (v2.1.0), and `GarveyMethod.m` is adapted from it. They are not part of the original MEPviewer code.
- The threshold method is based on: Garvey MA, Ziemann U, Becker DA, Barker CA, Bartko JJ. New graphical method to measure silent periods evoked by transcranial magnetic stimulation. Clin Neurophysiol. 2001;112:1451–1460. https://doi.org/10.1016/S1388-2457(01)00581-8
- `MEP_Features.m` implements the method of Tecuapetla-Trejo et al. (2021). https://doi.org/10.1007/s11517-021-02315-z

## License

Copyright (C) 2026 Jason Friedman and Shay Ofir-Geva

MEPviewer is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License, version 3, as published by the Free Software Foundation. It is distributed without any warranty. See [LICENSE](LICENSE) for the full terms.
