function [MotorEntity] = Plot_Voltage_IEA(MotorEntity)
% initial parameters
MechAngle = MotorEntity.Vectors.MechAngle;
IEA = MotorEntity.Vectors.IEA;
Poles = MotorEntity.Configuration.Poles;
f = MotorEntity.Vectors.Frequency;
L = MotorEntity.Configuration.ActiveLength ;
PoleTurns = MotorEntity.Configuration.Winding.PoleTurns % total Turns per pole
Spp = MotorEntity.Configuration.Stator.Spp;
Layers = MotorEntity.Configuration.Winding.Layers;% winding layers (for you it's 2)
Ns = 2*PoleTurns/(Poles*Spp*Layers); % number of turns per slot (series)
% Ns = PoleTurns/(Poles*Spp*Layers); % number of turns per slot //
nq = Ns;
npp = Spp;
% 
idmaxT = MotorEntity.Results.idmaxT;
Az1 = MotorEntity.Results.Az1;
Az2 = MotorEntity.Results.Az2;
Az3 = MotorEntity.Results.Az3;

Fpermute=permute(Az1,[3 2 1]); % change dimensions
F2 = mean(Az1(8,:,:),3); % Magnetic Vector Potential
% FpermuteMean=mean(Fpermute,3);
F3 = Fpermute(1,:,8)'; % Magnetic Vector Potential
F3 = -F3';
% 


dLamda = MotorEntity.Results.dLamda_A;
f=50;
we = 2*pi*f;
dThetaE = deg2rad(IEA(2)-IEA(1));
Ea = (dLamda./dThetaE)*we;
E_IEA = rms(Ea,3);
plot(IEA,E_IEA);

for a=1:length(IEA)
%     dLamda(a) = (Poles*L*nq/npp*1)*(F2(a+1)-F2(a));
%     dLamda(length(IEA)) = dLamda(1);
    if a==length(IEA)
        dLamda(length(IEA)) = dLamda(length(IEA)-1);
    else
        dLamda(a) = (Poles*L*nq/npp*1)*(F2(a+1)-F2(a));
    end
    f = 50;
    we = 2*pi*f;
    % dTheta(a+1) = MechAngle(a+1)-MechAngle(a);
    dTheta = 12;
    E1(a) = -dLamda(a)/dTheta*we; %(Poles*Ns)*
end
    E1(length(IEA)) = E1(length(IEA)-1);
plot(IEA,smooth(E1));
title('Voltage - IEA');
xlabel('Internal Electric Angle (IEA)');
ylabel('Voltage');
end