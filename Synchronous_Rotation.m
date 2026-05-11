
    % General parameters
Poles = MotorEntity.Configuration.Poles;
MechAngle = MotorEntity.Vectors.MechAngle;
Current = MotorEntity.Vectors.Current;
IEA = MotorEntity.Vectors.IEA;
PhaseAMechanicalAxis = MotorEntity.Configuration.Winding.PhaseAMechanicalAxis; %@Create_Winding
PhaseMapping = MotorEntity.Configuration.Winding.PhaseMapping;
PoleTurns = MotorEntity.Configuration.Winding.PoleTurns; % total Turns per pole
Spp = MotorEntity.Configuration.Stator.Spp;
Layers = MotorEntity.Configuration.Winding.Layers;% winding layers (for you it's 2)
PhaseMapping = MotorEntity.Configuration.Winding.PhaseMapping;
Ns = 2*PoleTurns/(Poles*Spp*Layers); % number of turns per slot (series)
% Ns = PoleTurns/(Poles*Spp*Layers); % number of turns per slot //
nq = Ns;
npp = Spp;

for k= 1:length(Current)
    for j= 1:length(IEA)
        for i= 1:length(MechAngle)
            
            mi_modifyboundprop('BC SlidingBand',10,PhaseAMechanicalAxis+MechAngle(i)*2/Poles)
%             Add currents
            [MotorEntity] = Add_Currents(MotorEntity,k,j,i);
%             FEA_analysis
            [MotorEntity] = FEA_analysis(MotorEntity);
%             Torque Calculation
            [MotorEntity] = Torque_Calculation(MotorEntity,k,j,i);
            %% Magnetic Vector Potential A,B,C
            [MotorEntity] = Magnetic_Vector_Potential(MotorEntity,k,j,i);
            
%            
        end
    end
end

%%%%%%%%%%%%%%%%
%% CALCULATIONS
%%%%%%%%%%%%%%%%


%% Id_Iq_Calculations
[MotorEntity] = ABC_to_DQ_quantities(MotorEntity);

%% Tmean_TorqueRipple_Values
[TmaxIEA1,idmaxT,Tmean1,Torque_Ripple1,MotorEntity] = Tmean_TorqueRipple_Values(MotorEntity); % checked

%% Flux Linkage calc 
[MotorEntity] = Flux_Linkage_calc(MotorEntity);

%% Calculate Power_Factor
[cosf,mean_cosf] = Power_Factor(MotorEntity);

%% Find_Centroid_of_Elements
% [MotorEntity] = Find_Centroid_of_Elements(MotorEntity);

%%%%%%%%%%%%%%%%
%% PLOTS
%%%%%%%%%%%%%%%%

%% FullMap_Torque_Plot
[MotorEntity] = FullMap_Torque_Plot(MotorEntity); %checked

%% FullMap_Efficiency_Map_Plot
[MotorEntity] = Plot_Efficiency_Map(MotorEntity);

%% Plot IEA-Torque
[MotorEntity] = Plot_T_IEA(MotorEntity); %checked

%% Plot_Torque Ripple
[MotorEntity] = Plot_Torque_Ripple(MotorEntity); % IEA(5) =  ; checked

%% Flux plot
[MotorEntity] = dLamda_A_calc(MotorEntity);

% % Plot_Flux_Linkage_IEA
% [MotorEntity] = Plot_Flux_Linkage(MotorEntity,Az1);

% Plot_Flux_Linkage_MechAngle
[MotorEntity] = Plot_Flux_Linkage_MechAngle(MotorEntity);
% 
% figure(2);
% plot(MechAngle,Fpermute(:,1)); % Flux plot
% xlabel('Mechanical Angle (MechAngle)');
% ylabel('Flux');

%% Voltage - MechAngle - Time
[MotorEntity] = Plot_Voltage_MechAngle(MotorEntity); % change MechAngle with Time
[MotorEntity] = Plot_Voltage_Time(MotorEntity); % checked

%% Voltage - IEA
% Fpermute=permute(Az2,[3 2 1]); % change dimensions
[MotorEntity] = Plot_Voltage_IEA(MotorEntity); %check again

%% Plot IEA-FluxLinkage
[MotorEntity] = Plot_IEA_FluxLinkage(MotorEntity);

%% Plot IEA-Current-Idrms,Iqrms
[MotorEntity] = Id_Iq_RMS_Plot(MotorEntity);
