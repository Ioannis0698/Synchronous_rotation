function [MotorEntity] = Plot_Flux_Linkage_MechAngle(MotorEntity)
% 
MechAngle = MotorEntity.Vectors.MechAngle;
% Y = circshift(MechAngle,length(MechAngle)-16,2);

dLamda_A = MotorEntity.Results.dLamda_A;
Lamda_A2 = circshift(dLamda_A,length(dLamda_A)-18,2);

plot(MechAngle,Lamda_A2);
title('Flux Linkage(Phase A)');
xlabel('Mechanical Angle (MechAngle)');
ylabel('Flux Linkage');
end