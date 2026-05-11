function [MotorEntity] = Id_Iq_RMS_Plot(MotorEntity)
% initial parameters
Current = MotorEntity.Vectors.Current;
IEA = MotorEntity.Vectors.IEA;
% Id Iq RMS plot
Id = MotorEntity.Results.Id;
Iq = MotorEntity.Results.Iq;
Idrms = rms(Id,3);
Iqrms = rms(Iq,3);

Idrms = Idrms(:,[length(Idrms):-1:1]);
Iqrms = Iqrms(:,[length(Iqrms):-1:1]);
figure(1);
title('Idrms');
xlabel('Internal Electric Angle (IEA)');
ylabel('Current Amplitude');
contour(IEA,Current,Idrms);
figure(2);
title('Iqrms');
xlabel('Internal Electric Angle (IEA)');
ylabel('Current Amplitude');
contour(IEA,Current,Iqrms);
end