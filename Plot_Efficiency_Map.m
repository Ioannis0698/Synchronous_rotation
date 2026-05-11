function [MotorEntity] = Plot_Efficiency_Map(MotorEntity)
% initial parameters
Current = MotorEntity.Vectors.Current;

Poles = MotorEntity.Configuration.Poles;
MechAngle = MotorEntity.Vectors.MechAngle;
f = MotorEntity.Vectors.Frequency;
L = MotorEntity.Configuration.ActiveLength ;
PoleTurns = MotorEntity.Configuration.Winding.PoleTurns; % total Turns per pole
Spp = MotorEntity.Configuration.Stator.Spp;
Layers = MotorEntity.Configuration.Winding.Layers;% winding layers (for you it's 2)
Ns = 2*PoleTurns/(Poles*Spp*Layers); % number of turns per slot (series)
% Ns = PoleTurns/(Poles*Spp*Layers); % number of turns per slot //
nq = Ns;
npp = Spp;
ff = MotorEntity.Configuration.FillFactor;
m = 3; %Phases
Q = m*Spp*Poles;

%% Efficiency - wm
idmaxT = MotorEntity.Results.idmaxT;
T = -MotorEntity.Results.T;
dTheta= MechAngle(2)-MechAngle(1);
Frequency = MotorEntity.Vectors.Frequency;
Tmean = mean(T,3);
Tm = squeeze(Tmean(:,idmaxT))';
%% 
Aslot = MotorEntity.Results.A;
Jrms = rms(MotorEntity.Results.Ja(8,idmaxT,:),3);
Inom = Jrms*(10^6)*ff*Aslot/PoleTurns;
% 
rcu_20 = 1.75*10^-8;
theta = 70;
a = 3.9*10^-3;
rcu = rcu_20*(1+a*(theta-20));
% 
olf = 1.2;
%% Find daverage
WindingRadii           = MotorEntity.Configuration.Winding.SeparationRadius;
StatorSlotAngles       = MotorEntity.Configuration.Stator.StatorSlotAngles;
% SelectBlockLabel(zb,PhaseMapping{ilayer,iSlot},0,MeshSize,0,0,GroupID,0);
iSlot=1;
for ilayer=1:2
    rb = ( WindingRadii(ilayer) + WindingRadii(ilayer+1) )/2 ;
        zb(ilayer)      = rb*exp(1i*deg2rad(StatorSlotAngles(iSlot)));
end

x=real(zb);
y=imag(zb);
% mi_selectlabel(x(1),y(1));
% mi_selectlabel(x(1),y(1));
daverage = sqrt((x(1,end)-x(1,1))^2+(y(1,end)-y(1,1))^2);
lturn = olf*(2*L+2*daverage);
Acu = ff*Aslot/PoleTurns;
Rph = PoleTurns*Q/2/(m*Spp)*rcu*lturn/1000/Acu;

Pcu = 3*Inom^2*Rph;
%%

% Pfe = ;
% Pmag = ;
% Pprox = ;
% Plosses = Pcu+Pfe+Pmag+Pprox;
Plosses = 10^4;
Plosses = Pcu;
for e=1:length(Frequency)
    we(e) = 2*pi*Frequency(e);
    wm(e) = we(e)/(Poles/2);
    for g=1:length(Current)
        neff(e,g) = (Tm(g)*wm(e))/(Tm(g)*wm(e)+Plosses);
    end
end
figure(1);
clf;
hold on;
title('Full Map Efficiency');
pcolor(wm,Tm,neff');
shading interp;
contour(wm,Tm,neff','ShowText','on','Color',[1 1 1]);
xlabel('Rotor Speed');
ylabel('Torque');
    
    
% plot(wm,Tm,Pout);
% title('Efficiency Map');
% xlabel('Mechanical Angle (MechAngle°)');
% ylabel('Torque (Nm)');
end