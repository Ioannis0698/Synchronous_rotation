function [cosf,mean_cosf] = Power_Factor(MotorEntity)
% initial parameters
Current = MotorEntity.Vectors.Current;
IEA =       MotorEntity.Vectors.IEA;
idmaxT = MotorEntity.Results.idmaxT;
[MotorEntity] = Ld_Lq_Calculations(MotorEntity);
Ld = mean(MotorEntity.Results.Ld,3);
Lq = mean(MotorEntity.Results.Lq,3);


%% Power Factor
Id = mean(MotorEntity.Results.Id,3);
Iq = mean(MotorEntity.Results.Iq,3);
I_tot = mean(sqrt(Id.^2+Iq.^2),2);
% 
x = Ld./Lq;
% x = x*ones(1,length(Iq));

cosf = ((x-1).*Id.*Iq)./(sqrt((x.*Id).^2+Iq.^2).*sqrt(Id.^2+Iq.^2));
cosf(abs(cosf)>=1)=1;
cosf = abs(cosf);
% cosf((cosf)<=0)=1;

mean_cosf_Current = mean(abs(cosf(:,idmaxT)),2,'omitnan');
mean_cosf = mean(mean_cosf_Current,'omitnan');
max_cosf_Current = mean(abs((x-1)./(x+1)),2,'omitnan');
max_cosf_Current(abs(max_cosf_Current)>=1) = nan;
max_cosf = mean(max_cosf_Current,'omitnan');

MotorEntity.Results.cosf = cosf;
MotorEntity.Results.mean_cosf = mean_cosf;
%% plot
figure(2);
surf(I_tot,IEA,abs(cosf'))
xlabel('I_tot');
ylabel('IEA');
title('Power Factor');


end