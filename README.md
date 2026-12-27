# MEPviewer
A MATLAB app for inspecting motor-evoked potentials (MEPs)

This repository contains a MATLAB app for inspecting MEPs and extracting their features from EMG recordings exported from LabChart.

A full description of the app and demo data is planned.

## Authors

- Jason Friedman wrote the app.
- Shay Ofir-Geva revised it, following comments by Orit Wonderman Bar Sela.

## Third-party code and methods

- MEP offset detection is adapted from the TMS Analysis Toolbox: Cunningham D, Zhang B, Cahn A. Transcranial Magnetic Stimulation (TMS) Analysis Toolbox: A user friendly open source software for basic and advanced analysis and data sharing of TMS related outcomes. Brain Stimul. 2021;14(6):1641–1642. https://doi.org/10.1016/j.brs.2021.10.171
- `MEP_viewer2.mlapp.txt` is the source code of that toolbox (v2.1.0), and `GarveyMethod.m` is adapted from it. They are not part of the original MEPviewer code.
- The threshold method is based on: Garvey MA, Ziemann U, Becker DA, Barker CA, Bartko JJ. New graphical method to measure silent periods evoked by transcranial magnetic stimulation. Clin Neurophysiol. 2001;112:1451–1460. https://doi.org/10.1016/S1388-2457(01)00581-8
- `MEP_Features.m` implements the method of Tecuapetla-Trejo et al. (2021). https://doi.org/10.1007/s11517-021-02315-z

## License

Copyright (C) 2026 Jason Friedman and Shay Ofir-Geva

MEPviewer is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License, version 3, as published by the Free Software Foundation. It is distributed without any warranty. See [LICENSE](LICENSE) for the full terms.
