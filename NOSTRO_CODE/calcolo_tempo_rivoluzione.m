clc;clear;

% Constants
G_earth = 6.674e-11;
M_earth = 5.972e24; % kg
r_earth = 6374e3; % meters

% Parameters (to be tuned)
sat_height = 630e3; % meters
resolution_x = 8640;  % pixels
resolution_y = 15360;  % pixels
width = 11e3;     % larghezza strisciata in metri
pixel_pitch = 6e-6;  % meters
n_satellites = 60;  % number of satellites


% Satellite orbit radius
sat_orbit_radius = r_earth + sat_height;
fprintf("Satellite orbit radius: %.0f km\n", sat_orbit_radius/1000);


% Revolution time and velocity
T_revolution = 2*pi*sqrt((sat_height+r_earth)^3/G_earth/M_earth);
fprintf("Time of revolution: %.2f seconds (%.2f hours)\n", T_revolution, T_revolution/3600);
sat_orbit_circumference = 2*pi*(sat_height+r_earth);
fprintf("Satellite orbit circumference: %.2f km\n", sat_orbit_circumference/1000);
sat_velocity = sat_orbit_circumference / T_revolution;
fprintf("Satellite velocity: %.2f m/s\n", sat_velocity);
sat_ground_velocity = 2*pi*r_earth / T_revolution;
fprintf("Satellite ground velocity: %.2f m/s\n", sat_ground_velocity);


% FOV (field of view)
aperture_angle_rad = 2 * atan(width / (2*sat_height));
aperture_angle_deg = rad2deg(aperture_angle_rad);
fprintf("FOV: %.2f°\n", aperture_angle_deg);


% GDS (ground sampling distance)
GSD = width / resolution_x;  % meters per pixel
fprintf("GDS: %.3f m/pixel\n", GSD);


% Focal length (distance from lens to optical sensor)
focal_length = sat_height * pixel_pitch / GSD;
fprintf("Focal length: %.0f mm\n", focal_length*1000);


% ideal FPS for 100% covering
FPS_ideal = sat_ground_velocity / (resolution_y*GSD);
fprintf("Ideal FPS: %.4f frame per seconds\n", FPS_ideal);
fprintf("Time of satellite vision: %.4f seconds\n", 1/FPS_ideal);


% passing frequency of satellites (based on number of used satellites)
passing_frequence = T_revolution / n_satellites;
fprintf("Passing frequence (with %.0f satellites): %.4f seconds \n", n_satellites, passing_frequence);



% Satellites constellation scenario
scenario = 0;
if scenario == 1
    sc = satelliteScenario;
    sat1 = walkerDelta(sc, 7004000, 90, 1, 1, 0, ArgumentOfLatitude=0, Name="nameee");
    sat2 = walkerDelta(sc, 7004000, 90, 1, 1, 0, ArgumentOfLatitude=10,RAAN=-10, Name="nameee");
    sat3 = walkerDelta(sc, 7004000, 90, 1, 1, 0, ArgumentOfLatitude=20,RAAN=-20, Name="nameee");
    satelliteScenarioViewer(sc, ShowDetails=false);
end


scenario = 0;
if scenario == 1
    a=12;
    b=n_satellites*a;
    AOL_vector = -linspace(0,360*a,b);
    RAAN_vescor = linspace(-26*a,0,b);
    sc = satelliteScenario;
    for i = 1:b
        walkerDelta(sc, 7004000, 90, 1, 1, 0, ArgumentOfLatitude=AOL_vector(i),RAAN=RAAN_vescor(i), Name="nameee");
    end
    satelliteScenarioViewer(sc, ShowDetails=false);
end


scenario = 1;
if scenario == 1
    sc = satelliteScenario;
    sat = walkerDelta(sc, 7004000, 40, 600, 30, 1, ArgumentOfLatitude=45, Name="Galileo");
    satelliteScenarioViewer(sc, ShowDetails=false);
end


scenario = 0; % equator 
if scenario == 0
    sc = satelliteScenario;
    sat = walkerDelta(sc, 7004000, 5, 60, 1, 0, ArgumentOfLatitude=45, Name="Galileo");
    satelliteScenarioViewer(sc, ShowDetails=false);
end


% Satellite Ground Track visualizer here: https://observablehq.com/@jake-low/satellite-ground-track-visualizer

% Yolo2 at https://it.mathworks.com/matlabcentral/fileexchange/105830-detection-of-ships-on-satellite-images-using-yolo-v2