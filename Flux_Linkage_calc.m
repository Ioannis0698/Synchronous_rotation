function [MotorEntity] = Flux_Linkage_calc_optimization(MotorEntity)
%% Flux Linkage calc
MechAngle = MotorEntity.Vectors.MechAngle;
Poles = MotorEntity.Configuration.Poles;
L = MotorEntity.Configuration.ActiveLength;% motor active length in mm
PoleTurns = MotorEntity.Configuration.Winding.PoleTurns; % total Turns per pole
Spp = MotorEntity.Configuration.Stator.Spp;
Layers = MotorEntity.Configuration.Winding.Layers;% winding layers (for you it's 2)
PhaseMapping = MotorEntity.Configuration.Winding.PhaseMapping;
Ns = 2*PoleTurns/(Poles*Spp*Layers); % number of turns per slot (series)
% Ns = PoleTurns/(Poles*Spp*Layers); % number of turns per slot //
nq = Ns;
npp = Spp;
idmaxT = MotorEntity.Results.idmaxT;
Az1 = MotorEntity.Results.Az1;
Az2 = MotorEntity.Results.Az2;
Az3 = MotorEntity.Results.Az3;

LamdaA = (Poles*L*nq/npp*1).*Az1;
LamdaB = (Poles*L*nq/npp*-1).*Az2;
LamdaC = (Poles*L*nq/npp*1).*Az3;

% dLamda_A = (Poles*L*nq/npp*1)*gradient(Az1,3);
% specLamda = squeeze(dLamda_A(8,idmaxT,:));
% MotorEntity.Results.dLamda_A = dLamda_A;
end