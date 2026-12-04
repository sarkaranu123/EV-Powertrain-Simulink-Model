%% Nissan leaf data for Electric vehicle modeling and correlation with actual dyno data
% All parameters are in SI units
massVeh = 1710.665; %kg
gravity = 9.81; % m/s^2
mu1 = 0.006; % rolling resistance co-eff 1
mu2 = 0.0001; % rolling resistance co-eff 2
airDensity = 1.2754; %kg/m3
height = 1.59; %meter
width = 1.41;% meter
aeroDragCoeff = 0.28;
frontArea = 3.8065;
grade_road = atan(0.06); % its 6 percentage through out the test
r_wh = 0.2032;% meter
J_wheel = 4*0.65; %kg-m^2 multiplied by 4 because of four wheels
fd_ratio = 7.9377; % final drive ratio
r_mass = 0.64; % ratio of vehicle mass on the driven wheel
accessory_load = 500; %500 watt
inertia_fd = 0.1; % in kg-m^2
gear_efficiency = 0.89;
%% Motor data
mot.plant.init.inertia = 0.4; % in kg-m^2
mot.max_power = 110000; % in watt


%% Test chassis speed
% test_spd = xlsread('Vehicle_Parameters','Sheet1','A2:J5602');
% test_speed = [test_spd(:,1) test_spd(:,5)];
%% Driver parameters
drv.ctrl.lin_spd_below_which_chas_stopped = 0.01; %in mile per hour

%% Efficiency map of Final drive differential
KyFDEF_SpdTrq_Ti = [0.001 0.2 0.4 0.6 0.8 1]*443; % Input torque to Final drive
KxFDEF_SpdTrq_Ni = [0 1000 2000 3000 4000]; %Speed input to Final drive
KeFDEF_SpdTrq_fdrive = [0.968 0.957 0.951 0.942 0.93;
                        0.9685 0.9685 0.9685 0.9685 0.9685;
                        0.969 0.968 0.9675 0.967 0.967;
                        0.9695 0.968 0.968 0.968 0.968;
                        0.97 0.9687 0.9685 0.9683 0.9681;
                        0.97 0.97 0.97 0.97 0.97];
                    
%% Co-efficient of friction vs Vehicle speed
KyCOFRI_vehSpd = [0.00286872600000000;0.748859630000000;1.30844436400000;...
    1.72813291400000;2.24108558600000;2.70740619700000;3.26699093000000;...
    3.77994360200000;4.01310390800000;4.33958937200000;4.57287175100000;...
    4.80609309300000;5.45918609600000;5.97232187800000;6.76537210000000;...
    7.55848335900000;8.21169843500000;8.95811659600000;9.33147826900000;...
    9.65826891700000;10.0316916300000;10.5919477600000;11.3855473200000;...
    12.2256568600000;12.9259312500000;13.4393722200000;14.3730510600000;...
    15.6333984800000;16.8004817800000;17.8740568100000;18.6234657700000;...
    19.3726916200000;19.9345347200000;20.6368843600000;21.2924188300000;...
    21.6203691800000;21.9947684700000;22.3227798600000;22.8838905100000;...
    23.2581677300000;23.5855687500000;23.8662766600000;24.2874301000000;...
    24.6147700700000;24.9890473000000;25.3632024500000;25.6905424300000;...
    25.9713113800000;26.4390358400000;26.8601282300000;28.5388824300000;...
    29.9378442600000;31.1037068300000;32.6425038100000;34.0880977000000;...
    35.5803236600000;37.5389312600000;39.0777282400000;40.2435297700000];
Kt_COFRI_vehSpd = [0.969241558000000;0.970561307000000;0.970569446000000;...
    0.970575549000000;0.970583009000000;0.970589791000000;0.970597929000000;0.970605389000000;0.970608780000000;0.969959078000000;0.968653570000000;0.968002512000000;0.965394209000000;0.963438321000000;0.960177603000000;0.956262436000000;0.952345235000000;0.949083839000000;0.945817017000000;0.941895068000000;0.937973798000000;0.930782993000000;0.921632231000000;0.913791046000000;0.905293376000000;0.900065241000000;0.888953166000000;0.875228040000000;0.861501558000000;0.850391517000000;0.815062101000000;0.781696034000000;0.757489546000000;0.726740598000000;0.697954320000000;0.681597833000000;0.667205372000000;0.650194436000000;0.633841340000000;0.620757778000000;0.610291335000000;0.600478664000000;0.584777982000000;0.574965989000000;0.561882427000000;0.550107764000000;0.540295770000000;0.529828650000000;0.514783096000000;0.499736864000000;0.499761279000000;0.499781624000000;0.499144129000000;0.499820959000000;0.499841983000000;0.499863685000000;0.499237719000000;0.499914549000000;0.499931503000000];

%% Regen_fraction
Ky_regenFrc = [0;1.69026872800000;2.75050013800000;5.50917196600000;8.26797998800000;11.0267426100000;13.8495168100000;16.6722910100000;19.4622876500000;22.1865929800000;24.9764534300000;27.7992730200000;29.1121912500000];
Kt_regenFrc = [0;0.499620168000000;0.801337131000000;0.848872155000000;0.900556583000000;0.950857876000000;0.951378443000000;0.951899010000000;0.953796658000000;0.954299066000000;0.952047311000000;0.953951012000000;0.954193136000000];

%% Electric motor efficiency
% load('EM_effiency_map');
% Ky_MOTOR_eff_spd = EM_3.eta_map.omega_rads; %in RPM
% Kx_MOTOR_eff_trq = EM_3.eta_map.tau_nm;
% Kt_MOTOR_eff = EM_3.eta_map.efficiency;

Motor_eff_data = readmatrix('Nissan Leaf Motor Efficiency.xls');
Motor_eff_data = Motor_eff_data(~all(isnan(Motor_eff_data),2),:);

Motor_eff.Speed  = Motor_eff_data(:,1);
Motor_eff.Torque = Motor_eff_data(:,17);
Motor_eff.eff    = Motor_eff_data(:,2:16);
% Kx_MOTOR_eff_trq = [0 3:44:443];
% Ky_MOTOR_eff_spd = (2*pi/60).*[0 500:500:4500 6000];
% Kt_MOTOR_eff = [0.859750000000000,0.859750000000000,0.859750000000000,0.859750000000000,0.859750000000000,0.859750000000000,0.859750000000000,0.859750000000000,0.859750000000000,0.859750000000000,0.859750000000000,0.859750000000000;
%     0.859750000000000,0.826500000000000,0.855000000000000,0.807500000000000,0.760000000000000,0.722000000000000,0.684000000000000,0.646000000000000,0.617500000000000,0.589000000000000,0.560500000000000,0.532000000000000;
%     0.859750000000000,0.807500000000000,0.893000000000000,0.864500000000000,0.845500000000000,0.817000000000000,0.788500000000000,0.769500000000000,0.741000000000000,0.722000000000000,0.703000000000000,0.684000000000000;
%     0.859750000000000,0.788500000000000,0.893000000000000,0.883500000000000,0.874000000000000,0.855000000000000,0.836000000000000,0.817000000000000,0.741000000000000,0.722000000000000,0.703000000000000,0.684000000000000;
%     0.859750000000000,0.779000000000000,0.902500000000000,0.902500000000000,0.883500000000000,0.874000000000000,0.836000000000000,0.817000000000000,0.741000000000000,0.722000000000000,0.703000000000000,0.684000000000000;
%     0.859750000000000,0.769500000000000,0.902500000000000,0.902500000000000,0.893000000000000,0.874000000000000,0.836000000000000,0.817000000000000,0.741000000000000,0.722000000000000,0.703000000000000,0.684000000000000;
%     0.859750000000000,0.769500000000000,0.902500000000000,0.912000000000000,0.902500000000000,0.874000000000000,0.836000000000000,0.817000000000000,0.741000000000000,0.722000000000000,0.703000000000000,0.684000000000000;
%     0.859750000000000,0.760000000000000,0.902500000000000,0.912000000000000,0.902500000000000,0.874000000000000,0.836000000000000,0.817000000000000,0.741000000000000,0.722000000000000,0.703000000000000,0.684000000000000;
%     0.859750000000000,0.760000000000000,0.902500000000000,0.902500000000000,0.902500000000000,0.874000000000000,0.836000000000000,0.817000000000000,0.741000000000000,0.722000000000000,0.703000000000000,0.684000000000000;
%     0.859750000000000,0.750500000000000,0.902500000000000,0.902500000000000,0.902500000000000,0.874000000000000,0.836000000000000,0.817000000000000,0.741000000000000,0.722000000000000,0.703000000000000,0.684000000000000;
%     0.859750000000000,0.750500000000000,0.902500000000000,0.902500000000000,0.902500000000000,0.874000000000000,0.836000000000000,0.817000000000000,0.741000000000000,0.722000000000000,0.703000000000000,0.684000000000000];

% Motor_char = xlsread('Motor_Charac','A2:D66');
% Ky_MOTR_CHRCTR_spd_neg = Motor_char(:,4)/(30/pi);
% Kt_MOTR_CHRCTR_trq_neg = -1*Motor_char(:,2);
% Ky_MOTR_CHRCTR_spd_pos = Motor_char(:,4)/(30/pi);
% Kt_MOTR_CHRCTR_trq_pos = Motor_char(:,2);

% Speed (rpm)
spd_rpm = [ ...
    0
    500
    1000
    1500
    2000
    2500
    3000
    3500
    4000
    4500
    5000
    6000
    7000
    8000
    9000
    10000];

% Torque (Nm)
trq_nm = [ ...
    320
    320
    320
    320
    320
    320
    320
    300
    280
    260
    240
    200
    170
    150
    130
    110];

Ky_MOTR_CHRCTR_spd_pos = spd_rpm/(30/pi);
Kt_MOTR_CHRCTR_trq_pos = trq_nm;

Ky_MOTR_CHRCTR_spd_neg = spd_rpm/(30/pi);
Kt_MOTR_CHRCTR_trq_neg = -trq_nm;

%% Battery
ess.plant.init.capacity =176; %51 Ahr is average capacity obtained from test. Since there are total 96 cells in the whole battery pack

ess.plant.init.soc_min = 0.1;
ess.plant.init.columbeff = 0.99;


% SoC vs Charge resistance relation
Ky_SoC_ChrgResi = [11.0883184600000,13.3059821500000,17.0760104200000,21.5113378100000,24.2834174200000,27.3881465900000,31.4908244200000,34.2629040300000,36.8132172800000,40.1397128100000,41.8029605800000,45.1294561200000,48.8994843900000,51.8933303800000,54.9980595400000,58.1027887100000,60.4313355900000,62.0945833600000,66.7516771100000,70.1890558300000,72.2958363400000,75.5114486900000,78.7270610400000,82.3862061300000,84.6038698200000,87.1541830700000,89.2609635700000,92.5874591100000];
Kt_SoC_ChrgResi = [0.0965176350000000,0.0985065320000000,0.100084051000000,0.102057839000000,0.102439752000000,0.102418598000000,0.103192247000000,0.101570153000000,0.100350371000000,0.0983236970000000,0.0975107610000000,0.0970872940000000,0.0962600040000000,0.0950372000000000,0.0954168470000000,0.0945940890000000,0.0945782230000000,0.0945668910000000,0.0953367620000000,0.0961149440000000,0.0961005890000000,0.0976818860000000,0.0988623810000000,0.100440655000000,0.105235164000000,0.110027406000000,0.114421869000000,0.121613633000000];

% SoC vs Discharge resistance relation
Ky_SoC_DischrgResi = [10.3140803800000;13.8630112700000;20.2954485000000;25.7297489100000;30.6095288800000;32.9385147700000;36.8201579300000;40.5908969900000;43.1416910700000;46.9124301300000;50.9049773800000;55.5629491600000;61.1081536700000;66.6533581800000;71.3113299600000;75.5256853900000;81.4036021600000;84.1762044200000;87.2815189400000;91.6067784600000];
Kt_SoC_DischrgResi = [0.122828191000000;0.127023251000000;0.134212642000000;0.137191299000000;0.141378182000000;0.138351824000000;0.134111105000000;0.130473478000000;0.127445756000000;0.123808128000000;0.121373957000000;0.120742926000000;0.121913673000000;0.123084419000000;0.124260617000000;0.125439541000000;0.127210653000000;0.137434580000000;0.148258873000000;0.163894946000000];



%% Loading SoC-OCV curve
% capa_OCV = xlsread('Capa_test','A1:C29');
% capa_flip = flipud(capa_OCV(:,1));
% SOC = capa_OCV(:,1);
% plot(SOC(:,1),capa_OCV(:,3));
% SoC_30 = interp1(SOC,capa_OCV(:,3),30.576);
% Ky_SOC_OCV = flipud(SOC);
% Kt_SOC_OCV = flipud(capa_OCV(:,3));
%% Obtaining SoC-OCV curve from test data
dyno.batt1 = readmatrix('For_SOC_OCV','Sheet','83_to_76','Range','A2:D5602');
dyno.batt2 = readmatrix('For_SOC_OCV','Sheet','65_to_43','Range','A2:D5602');
dyno.batt3 = readmatrix('For_SOC_OCV','Sheet','43_to_31','Range','A2:D6517');
dyno.batt4 =readmatrix('For_SOC_OCV','Sheet','31_to_25','Range','A2:D13352');
dyno.batt5 = readmatrix('For_SOC_OCV','Sheet','25_to_16','Range','A2:D13352');
dyno.batt6 = readmatrix('For_SOC_OCV','Sheet','30_to_17','Range','A2:D13352');
dyno.batt7 = readmatrix('For_SOC_OCV','Sheet','17_to_9','Range','A2:D4703');
dyno.batt8 = readmatrix('For_SOC_OCV','Sheet','100_to_62','Range','A2:D48402');
dyno.batt9 = readmatrix('For_SOC_OCV','Sheet','62_to_38','Range','A2:D12562');
dyno.batt10 = readmatrix('For_SOC_OCV','Sheet','38_to_14','Range','A2:D41482');
dyno.batt11 = readmatrix('For_SOC_OCV','Sheet','14_to_0.3','Range','A2:D6624');
dyno.batt12 = readmatrix('For_SOC_OCV','Sheet','34_to_24','Range','A2:D7852');
dyno.batt13 = readmatrix('For_SOC_OCV','Sheet','24_to_15','Range','A2:D13942');
dyno.batt14 = readmatrix('For_SOC_OCV','Sheet','15_to_0','Range','A2:D7216');
SOC = [];
OCV = [];
for k =1:1:14
    Battery = eval(strcat('dyno.batt',num2str(k)));
    indices = find(abs(Battery(:,2))<=2);
    soc = Battery(indices,4);
    ocv = Battery(indices,3);
    SOC = [SOC;soc];
    OCV = [OCV;ocv];
end

filter_indi = find(OCV>=257);
SOC_filter = SOC(filter_indi);
OCV_filter = OCV(filter_indi);

p = polyfit(SOC_filter,OCV_filter,5);
Ky_SOC_OCV = linspace(0,100,1000);
Kt_SOC_OCV = polyval(p,Ky_SOC_OCV);

% figure(1)
% plot(SOC,OCV,'.');
% hold all
% plot(SOC_filter,OCV_filter,'.');
% plot(Ky_SOC_OCV,Kt_SOC_OCV,'b','linewidth',1.3);
% title('Curve fitted SoC-OCV relationship')
% xlabel('State of Charge (%)','FontSize',12,'FontWeight','bold','Color','b')
% ylabel('Open Circuit voltage','FontSize',12,'FontWeight','bold','Color','b')
% ylim([250 400])

%% For obtaining SoC_internal resistance relationship
% SOC_for_IR = [];
% IR_pos = [];
% IR_neg = [];
% for k =1:1:14
%     Battery = eval(strcat('dyno.batt',num2str(k)));
%     indices = find(abs(Battery(:,2))>=5);
%     soc = Battery(indices,4);
%     ocv = pchip(Ky_SOC_OCV,Kt_SOC_OCV,soc);
%     SOC_for_IR = [SOC_for_IR;soc];
%     OCV = [OCV;ocv];
% end
%% Loading Drivecycle data
DC1 = xlsread('Vehicle_Parameters','61508010_Test_data','A2:K13352');
DC2 = xlsread('Vehicle_Parameters','61508013_Test_data','A2:K42630');
DC3 = xlsread('Vehicle_Parameters','61508014_Test_data','A2:K12562');
DC4 = xlsread('Vehicle_Parameters','61508015_Test_data','A2:K41482');


load('Drive_cycle');
% RMSE_SOC = [];
% RMSE_CURR = [];
% RMSE_VOLT = [];
for i = 1:1:4

    %dyno_data = eval(strcat('DC',num2str(i)));
    dyno_data = DC1;
    dyno.time = dyno_data(:,1);
    dyno.speed_mps = dyno_data(:,5)*0.44704;
    dyno.tractive_force = dyno_data(:,6);
    dyno.tractive_torque = r_wh*dyno_data(:,6);
    dyno.grade = dyno_data(:,11);
    tractive_trq_ref = [dyno.time dyno.tractive_torque];
    dyno.batt_current = dyno_data(:,7);
    reference_current = [dyno.time dyno.batt_current];
    dyno.batt_volt = dyno_data(:,8);
    dyno.batt_SOC = dyno_data(:,10);
    dyno.pedal = dyno_data(:,9);
    batt_actual_current = [dyno.time dyno.batt_current];
    batt_actual_soc = [dyno.time dyno.batt_SOC];
    batt_actual_volt = [dyno.time dyno.batt_volt];
    speed_profile = [dyno.time dyno.speed_mps];
    road_grade = [dyno.time dyno.grade];
    ess.plant.init.soc_init = dyno.batt_SOC(1,1)/100; % in percentage
sim_start = dyno.time(1);
sim_stop = dyno.time(end);
    sim('Chevy_spark_SIR(2).slx');
end
%     end   
   %% RMSE calculation    
%     RMSE_soc  = sqrt((sum((Batt_SOC_simu(1:end)) - dyno.batt_SOC(1:end-1))).^2)...
%     /(length(dyno.batt_SOC));
%     RMSE_curr  = sqrt((sum((Batt_CURR_simu(1:end)) - dyno.batt_current(1:end-1))).^2)...
%     /(length(dyno.batt_SOC)); 
%     RMSE_volt  = sqrt((sum((Batt_VOLT_simu(1:end)) - dyno.batt_volt(1:end-1))).^2)...
%     /(length(dyno.batt_SOC));
%% Plotting four signals
% figure(2)
% subplot(3,1,1)
% hold all
% plot(dyno.time,dyno.batt_SOC,'r','linewidth',1.15);
% plot(dyno.time(1:end-1),Batt_SOC_simu,'b','linewidth',1.15);
% title('61508014 Test Data Comparison')
% xlabel('Time (sec)','FontSize',12,'FontWeight','bold','Color','k')
% ylabel('State of Charge','FontSize',12,'FontWeight','bold','Color','k')
% xlim([-10 1250])
% legend('Dyno Test SoC','Simulated SoC')
% 
% subplot(3,1,2)
% hold all
% plot(dyno.time,dyno.batt_current,'r','linewidth',1.15);
% plot(dyno.time(1:end-1),Batt_CURR_simu,'b','linewidth',1.15);
% xlabel('Time (sec)','FontSize',12,'FontWeight','bold','Color','k')
% ylabel('Battery input current','FontSize',12,'FontWeight','bold','Color','k')
% xlim([-10 1250])
% legend('Dyno Test current','Simulated current')
% 
% subplot(3,1,3)
% hold all
% plot(dyno.time,dyno.batt_volt,'r','linewidth',1.15);
% plot(dyno.time(1:end-1),Batt_VOLT_simu,'b','linewidth',1.15);
% 
% xlabel('Time (sec)','FontSize',12,'FontWeight','bold','Color','k')
% ylabel('Battery terminal voltage','FontSize',12,'FontWeight','bold','Color','k')
% xlim([-10 1250])
% ylim([300 400])
% legend('Dyno Test voltage','Simulated voltage')

 
%% Ideal motor charac
% Spd = [0
% 191.8735892
% 240.8552333
% 261.7991667
% 282.7431
% 314.159
% 366.5188333
% 418.8786667
% 471.2385
% 523.5983333
% 575.9581667
% ];
% Trq = [443
% 443
% 352.9090849
% 324.6763581
% 300.6262575
% 270.5636318
% 231.9116844
% 202.9227238
% 180.3757545
% 162.3381791
% 147.5801628
% ];
% figure (4)
% plot(Spd,Trq,'color','g','linewidth',1.3);
% title('Ideal Motor characteristic curve')
% xlabel('Speed (rad/sec)','FontSize',12,'FontWeight','bold','Color','g')
% ylabel('Torque (N-m)','FontSize',12,'FontWeight','bold','Color','g')

%% Spark EV 2015 Motor charac
% plot(Ky_MOTR_CHRCTR_spd_neg, Kt_MOTR_CHRCTR_trq_neg,'b','linewidth',1.3)
% title('Spark EV 2015 Motor characteristic curve')
% xlabel('Speed (rad/sec)','FontSize',12,'FontWeight','bold','Color','b')
% ylabel('Torque (N-m)','FontSize',12,'FontWeight','bold','Color','b')

% figure()
% plot(tractive_trq_ref(:,1),tractive_trq_ref(:,2),'color','g','linewidth',1.3);
% title('Reference vehicular torque')
% xlabel('Time (sec)','FontSize',12,'FontWeight','bold','Color','g')
% ylabel('Torque (N-m)','FontSize',12,'FontWeight','bold','Color','g')cl