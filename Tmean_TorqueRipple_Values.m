function [TmaxIEA,idmaxT,Tmean,Torque_Ripple,MotorEntity] = Tmean_TorqueRipple_Values(MotorEntity)
T = MotorEntity.Results.T;
T2 = -mean(T(:,:,:),3); % mean values for MechAngle
[TmaxIEA,idmaxT] = max(T2(8,:)); % find max(mean values) and column
% T2 = T2(8,idmaxT); % Torque Ripple IEA(8) = 84; Current(8) = 100%
Tmean = mean(mean(-T(8,:,:),3));
Torque_Ripple = (max(-T(8,idmaxT,:))-min(-T(8,idmaxT,:)))/Tmean;
T3 = -T(8,idmaxT,:);

% Save in MotorEntity
MotorEntity.Results.idmaxT = idmaxT;
MotorEntity.Results.Torque_Ripple = Torque_Ripple;
MotorEntity.Results.Tmean = Tmean;

% Tpermute = permute(T2,[2 3 1]); % change dimensions
% %% Find Tmax
% Tmax = abs(Tpermute(:,1));
% for h=1:length(Tpermute) 
%     if abs(Tpermute(:,h)) >= Tmax
%        Tmax = abs(Tpermute(:,h));
%     end
% end
% MotorEntity.Results.Tmax = Tmax;
% %% Find Tmin
% Tmin = abs(Tpermute(:,1));
% for h=1:length(Tpermute) 
%     if abs(Tpermute(:,h)) <= Tmin
%        Tmin = abs(Tpermute(:,h));
%     end
% end
% MotorEntity.Results.Tmin = Tmin;
%% Tmean 
% Tmean = abs(mean(Tpermute));
% save in MotorEntity
% MotorEntity.Results.Tmean = Tmean;

%% Torque_Ripple_Value
% Torque_Ripple =(Tmax-Tmin)/Tmean;
% save in MotorEntity
% MotorEntity.Results.Torque_Rippl = Torque_Rippl;

end