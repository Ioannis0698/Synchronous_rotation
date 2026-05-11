function [MotorEntity] = Plot_Voltage_Time(MotorEntity)
% initial parameters
Poles = MotorEntity.Configuration.Poles;
MechAngle = MotorEntity.Vectors.MechAngle;
f = MotorEntity.Vectors.Frequency;
L = MotorEntity.Configuration.ActiveLength ;
PoleTurns = MotorEntity.Configuration.Winding.PoleTurns % total Turns per pole
Spp = MotorEntity.Configuration.Stator.Spp;
Layers = MotorEntity.Configuration.Winding.Layers;% winding layers (for you it's 2)
Ns = 2*PoleTurns/(Poles*Spp*Layers); % number of turns per slot (series)
% Ns = PoleTurns/(Poles*Spp*Layers); % number of turns per slot //
nq = Ns;
npp = Spp;

%% Voltage - MechAngle
dLamda_A = MotorEntity.Results.dLamda_A;
dLamda_A2 = circshift(dLamda_A,length(dLamda_A)-18,2);
dTheta = deg2rad(MechAngle(2)-MechAngle(1));
f = 50;
we = 2*pi*f;%/(Poles/2)
dt = deg2rad(MechAngle)/we;
% dTheta(a+1) = MechAngle(a+1)-MechAngle(a);
for a=1:length(MechAngle)
    E1(a) = -dLamda_A2(a)/dTheta*we; %(Poles*Ns)*
%     E1(length(MechAngle)+1) = E1(31);
end
plot(dt,E1);
title('Induced Voltage');
xlabel('Time(s)');
ylabel('Voltage(V)');
end