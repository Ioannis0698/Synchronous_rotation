function [MotorEntity] = Plot_Torque_Ripple(MotorEntity,T)
% initial parameters
MechAngle = MotorEntity.Vectors.MechAngle;
T = MotorEntity.Results.T;
%% Torque Ripple
T2 = -mean(T(:,:,:),3); % mean values for MechAngle
[Tmean,idmaxT] = max(T2(8,:)); % find max(mean values) and column
% % Tpermute=permute(T,[3 2 1]); % change dimensions
% % T2 = Tpermute(:,1)'; % Torque Ripple
% T2 = T(8,8,:); % Torque Ripple IEA(8) = 84; Current(8) = 100%
% Tpermute = permute(T2,[2 3 1]); % change dimensions
% % T3 = Tpermute(:,1);
Ta = -T(8,idmaxT,:);
Ta = Ta(1,:);
figure(1);
plot(MechAngle,Ta); % Torque Ripple plot
title('Torque Ripple (IEA=126°)');
xlabel('Mechanical Angle (MechAngle)');
ylabel('Torque');
% T=-T;
end