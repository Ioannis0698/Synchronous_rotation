function [MotorEntity] = FullMap_Torque_Plot(MotorEntity,T)
% initial parameters
Current = MotorEntity.Vectors.Current;
IEA = MotorEntity.Vectors.IEA;
T = MotorEntity.Results.T;
% torque_plot
Tmean = mean(-T,3);
Tmean = Tmean(:,[length(Tmean):-1:1]);
figure(1);
clf;
hold on;
title('Full Map Torque');
pcolor(Current,IEA,Tmean');
shading interp;
contour(Current,IEA,Tmean','ShowText','on','Color',[1 1 1]);
xlabel('Current Amplitude percentage(Current)');
ylabel('Internal Electric Angle (IEA)');
end