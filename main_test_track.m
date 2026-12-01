%% Project #171: 3D Virtual Test Track for Autonomous Driving
% Main Entry Point Script (Run this single file for full simulation & export)
clear; clc; close all;

% 1. Create Driving Scenario (SampleTime = 0.1s, Duration = 25s)
scenario = drivingScenario('SampleTime', 0.1, 'StopTime', 25);

% 2. Highway with Elevation (Grades) and Curvature (4 Lanes)
roadCentersHwy = [0 0 0; 60 0 3; 120 30 6; 180 60 3; 240 60 0];
laneSpecHwy = lanespec([2 2], 'Width', 3.6);
road(scenario, roadCentersHwy, 'Lanes', laneSpecHwy, 'Name', 'Elevated_Highway');

% 3. Urban Cross-Road (Intersection) with Restricted Lane
roadCentersUrban = [120 -50 6; 120 30 6; 120 110 6];
laneTypes = [laneType('Driving') laneType('Restricted')];
laneSpecUrban = lanespec([1 1], 'Width', 3.5, 'Type', laneTypes);
road(scenario, roadCentersUrban, 'Lanes', laneSpecUrban, 'Name', 'Urban_Intersection');

% 4. Roundabout Loop at Highway Exit
theta = linspace(0, 2*pi, 25)';
R = 18; % Roundabout radius (m)
roundaboutCenters = [240 + R*cos(theta), 60 + R*sin(theta), zeros(size(theta))];
road(scenario, roundaboutCenters, 'Lanes', lanespec(1, 'Width', 4.5), 'Name', 'Exit_Roundabout');

% 5. Ego Autonomous Vehicle (Equipped with Radar & Camera)
egoCar = vehicle(scenario, 'ClassID', 1, 'Name', 'Ego_Autonomous_Vehicle');
waypointsEgo = [5 -1.8 0; 60 -1.8 3; 120 28.2 6; 180 58.2 3; 222 60 0];
smoothTrajectory(egoCar, waypointsEgo, 12); % Speed: 12 m/s

% 6. Traffic Actors, Occlusions (Parked Truck), and Crossing Pedestrian
trafficCar = vehicle(scenario, 'ClassID', 1, 'Name', 'Crossing_Traffic_Car');
waypointsTraffic = [120 -45 6; 120 30 6; 120 105 6];
smoothTrajectory(trafficCar, waypointsTraffic, 7);

% Parked Truck acting as a Sensor Occlusion
parkedTruck = vehicle(scenario, 'ClassID', 2, 'Position', [85 -5.2 4.2], 'Name', 'Occlusion_Truck');

% Pedestrian Crossing the Road
pedestrian = actor(scenario, 'ClassID', 4, 'Length', 0.4, 'Width', 0.6, 'Height', 1.7, 'Name', 'Pedestrian');
waypointsPed = [165 66 3.5; 165 50 3.5];
smoothTrajectory(pedestrian, waypointsPed, 1.4);

% 7. Export Virtual Test Track to Industry-Standard OpenDRIVE (.xodr)
xodrFileName = 'Project171_3D_VirtualTestTrack.xodr';
export(scenario, 'OpenDRIVE', xodrFileName);
fprintf('SUCCESS: Exported OpenDRIVE file -> %s\n', xodrFileName);

% 8. Run Live 3D Chase View & Bird's-Eye Visualization
fig = figure('Name', 'Project #171: 3D Virtual Test Track Simulation', 'Position', [100 100 1000 500]);
subplot(1, 2, 1);
chasePlot(egoCar);
title('3D Ego-Vehicle Chase View');

subplot(1, 2, 2);
bep = birdsEyePlot('XLim', [-10 60], 'YLim', [-25 25]);
olPlotter = outlinePlotter(bep);
lmPlotter = laneMarkingPlotter(bep);
title('Sensor & Lane Detection View');

while advance(scenario)
    [lmv, lmf] = laneMarkingVertices(egoCar);
    plotLaneMarking(lmPlotter, lmv, lmf);
    [position, yaw, length, width, originOffset, color] = targetOutlines(egoCar);
    plotOutline(olPlotter, position, yaw, length, width, 'OriginOffset', originOffset, 'Color', color);
    pause(0.05);
end
fprintf('Simulation Completed Successfully!\n');