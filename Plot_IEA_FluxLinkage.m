function [MotorEntity] = Plot_IEA_FluxLinkage(MotorEntity,Az1)
% initial parameters
IEA = MotorEntity.Vectors.IEA;
% plot
idmaxT = MotorEntity.Results.idmaxT;
F_IEA = -permute(Az1,[2 3 1]); % change dimensions
F3 = F_IEA(:,idmaxT)'; % Flux Linkage - IEA
figure(2);
plot(IEA,smooth(F3)); % Torque-CurrentAngle plot
xlabel('Internal Electric Angle (IEA)');
ylabel('Flux Linkage');
end