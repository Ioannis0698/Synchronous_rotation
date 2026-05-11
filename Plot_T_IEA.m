function [MotorEntity] = Plot_T_IEA(MotorEntity,T)
% initial parameters
IEA = MotorEntity.Vectors.IEA;
T = MotorEntity.Results.T;
T_IEA = -mean(T,3); % change dimensions
T3 = T_IEA(:,:)'; % Torque Ripple - IEA
figure(2);
plot(IEA([length(IEA):-1:1]),T3); % Torque-CurrentAngle plot
xlabel('Internal Electric Angle (IEA)');
ylabel('Torque');
end