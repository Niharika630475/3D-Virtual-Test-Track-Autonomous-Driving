# 3D Virtual Test Track for Autonomous Driving (Project #171)

## Overview
This project implements a 3D virtual test track for autonomous driving simulation in MATLAB as part of the **MathWorks MATLAB and Simulink Challenge Projects (#171)**. Inspired by real-world proving grounds like Mcity and K-City, it combines highway and urban road infrastructures, elevation grades, occlusions, traffic actors, pedestrians, and sensor simulation, with export support to the industry-standard **OpenDRIVE (`.xodr`)** format.

## Features Included
- **Multi-Lane Elevated Highway & Urban Intersection:** 4-lane highway with elevation grades and curvatures intersecting a 2-lane urban cross-road.
- **Traffic & Occlusions:** Dynamic cross-traffic vehicles, crossing pedestrians, and static parked trucks creating sensor occlusions.
- **Sensor & Lane Detection:** Forward-looking radar/vision detection and lane boundary tracking on the autonomous ego vehicle.
- **OpenDRIVE Export:** Automatically generates `Project171_3D_VirtualTestTrack.xodr` compatible with RoadRunner and external driving simulators.

## How to Run (Single Main Entry Point)
1. Open MATLAB (R2023b or later) with **Automated Driving Toolbox** installed.
2. Clone or download this repository and open the folder in MATLAB.
3. Run the single main entry-point script:
   ```matlab
   main_test_track
   ```
4. The simulation will execute end-to-end, visualize the 3D virtual track and sensor detections, and export the `.xodr` OpenDRIVE file automatically.

## Author
- **Mallepalle Niharika** (G Pullaiah College of Engineering and Technology, India)
