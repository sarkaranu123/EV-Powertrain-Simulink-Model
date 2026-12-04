% Importing Artemis Urban Drive Cycle
Artimus_Urban = readmatrix('ArtemisUrbanDriveCycle-201201-182957.xlsx');

%% Vehicle Parameters
M  = 1630.665;      
Md = 80;            
GVM = M + Md;
g = 9.81;
GVW = GVM * g;

A   = 3.8065;       
rho = 1.225;        
Cd  = 0.28;
Crf = 0.015;
Rw  = 0.2032;       

%% Transmission
GR   = 7.9377;
Neff = 0.89;

%% ================= MOTOR =================

Motor_eff_data = readmatrix('Nissan Leaf Motor Efficiency.xls');

% Remove text / NaN rows if any
Motor_eff_data = Motor_eff_data(~all(isnan(Motor_eff_data),2),:);

Motor_eff.Speed   = Motor_eff_data(:,1);      % Column 1
Motor_eff.Torque = Motor_eff_data(:,17);     % Column 17
Motor_eff.eff    = Motor_eff_data(:,2:16);   % Columns 2 to 16

% Ensure same size for surf()
Motor_eff.Speed   = Motor_eff.Speed(:);      % column vector
Motor_eff.Torque = Motor_eff.Torque(:);      % column vector

[X1,Y1] = meshgrid(Motor_eff.Speed, Motor_eff.Torque);

Z1 = Motor_eff.eff';

figure('Name','Motor Efficiency')
surf(X1, Y1, Z1)
xlabel('Motor Speed (rpm)')
ylabel('Motor Torque (Nm)')
zlabel('Efficiency (%)')
title('Motor Efficiency Map')
shading interp
grid on



%% ============ MOTOR REGENERATIVE ============

Motor_reff_data = readmatrix('Nissan Leaf Motor Regenerative efficiency.xls');
Motor_reff_data = Motor_reff_data(~all(isnan(Motor_reff_data),2),:);

Motor_reff.Speed   = Motor_reff_data(:,1);
Motor_reff.Torque = Motor_reff_data(:,17);
Motor_reff.eff    = Motor_reff_data(:,2:16);

[X2,Y2] = meshgrid(Motor_reff.Speed, Motor_reff.Torque);

Z2 = Motor_reff.eff';

figure('Name','Motor Regenerative Efficiency')
surf(X2,Y2,Z2)
xlabel('Motor Speed (rpm)')
ylabel('Motor Torque (Nm)')
zlabel('Efficiency (%)')
title('Motor Regenerative Efficiency')
shading interp
grid on



%% ============ CONTROLLER MOTORING ============

Motor_controller_eff_data = readmatrix('Nissan Leaf Motor Controller Efficiency.csv');
Motor_controller_eff_data = Motor_controller_eff_data(~all(isnan(Motor_controller_eff_data),2),:);

Motor_controller_eff.Speed   = Motor_controller_eff_data(:,1);
Motor_controller_eff.Torque = Motor_controller_eff_data(:,17);
Motor_controller_eff.eff    = Motor_controller_eff_data(:,2:16);

[X3,Y3] = meshgrid(Motor_controller_eff.Speed, Motor_controller_eff.Torque);

Z3 = Motor_controller_eff.eff';

figure('Name','Motor Controller Motoring Efficiency')
surf(X3,Y3,Z3)
xlabel('Controller Speed (rpm)')
ylabel('Controller Torque (Nm)')
zlabel('Efficiency (%)')
title('Controller Motoring Efficiency')
shading interp
grid on

%% CONTROLLER REGEN FIXED MAP

Motor_controller_reff.Speed  = [0 3000 6000 9000];
Motor_controller_reff.Torque = [0 50 100 150];

Motor_controller_reff.eff = [
90 91 92 93;
89 90 91 92;
88 89 90 91;
87 88 89 90];

%% ============ CONTROLLER REGEN ============

Motor_controller_reff_data = ...
readmatrix('Nissan leaf motor controller regenerative efficiency.csv');

if isempty(Motor_controller_reff_data)

    disp('Regen controller file empty. Skipping plot.')

else

    Speed = Motor_controller_reff_data(:,1);
    Torque = Motor_controller_reff_data(:,2);
    Eff = Motor_controller_reff_data(:,3);

    figure('Name','Motor Controller Regenerative Efficiency')

    scatter3(Speed, Torque, Eff, 80, Eff, 'filled')

    xlabel('Controller Speed (rpm)')
    ylabel('Controller Torque (Nm)')
    zlabel('Efficiency (%)')
    title('Controller Regenerative Efficiency')
    grid on
    colorbar

end
%% Battery
Distance  = 4.874;   
B_Voltage = 364.8;   
ISOC      = 1;       

%% Cell
Cv   = 3.8;    
Ccap = 33.1;  