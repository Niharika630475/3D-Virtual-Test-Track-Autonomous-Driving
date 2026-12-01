% Module 1: 3D Virtual Test Track (Highway + Urban Intersection + Elevation)
scenario = drivingScenario('SampleTime', 0.1, 'StopTime', 30);

% 1. Highway with Elevation (Grade) and Curvature
roadCenters1 = [0 0 0; 50 0 2; 100 20 5; 150 50 2; 200 50 0];
laneSpec1 = lanespec([2 2], 'Width', 3.6); % 4-lane highway
road(scenario, roadCenters1, 'Lanes', laneSpec1, 'Name', 'Elevated_Highway');

% 2. Urban Cross-Road (Intersection)
roadCenters2 = [100 -40 5; 100 20 5; 100 80 5];
laneSpec2 = lanespec([1 1], 'Width', 3.5); % 2-lane urban road
road(scenario, roadCenters2, 'Lanes', laneSpec2, 'Name', 'Urban_CrossRoad');

% 3. Add Ego Vehicle (Autonomous Car)
egoCar = vehicle(scenario, 'ClassID', 1, 'Name', 'Autonomous_Ego_Car');
waypoints = [5 -1.8 0; 50 -1.8 2; 100 18.2 5; 150 48.2 2; 195 48.2 0];
speed = 15; % m/s
smoothTrajectory(egoCar, waypoints, speed);

% 4. Visualize the 3D Test Track
plot(scenario, 'RoadCenters', 'on', 'Waypoints', 'on');
title('Project #171: 3D Virtual Test Track - Module 1');