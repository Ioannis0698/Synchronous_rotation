function [MotorEntity] = dLamda_A_calc(MotorEntity)
%% Flux Linkage calc
MechAngle = MotorEntity.Vectors.MechAngle;
Poles = MotorEntity.Configuration.Poles;
L = MotorEntity.Configuration.ActiveLength;% motor active length in mm
PoleTurns = MotorEntity.Configuration.Winding.PoleTurns % total Turns per pole
Spp = MotorEntity.Configuration.Stator.Spp;
Layers = MotorEntity.Configuration.Winding.Layers;% winding layers (for you it's 2)
PhaseMapping = MotorEntity.Configuration.Winding.PhaseMapping;
Ns = 2*PoleTurns/(Poles*Spp*Layers); % number of turns per slot (series)
% Ns = PoleTurns/(Poles*Spp*Layers); % number of turns per slot //
nq = Ns;
npp = Spp;
% 
idmaxT = MotorEntity.Results.idmaxT;
Az1 = MotorEntity.Results.Az1;
Az2 = MotorEntity.Results.Az2;
Az3 = MotorEntity.Results.Az3;
Fpermute=permute(Az1,[3 2 1]); % change dimensions
F2 = Fpermute(:,idmaxT,8)'; % Magnetic Vector Potential

for a=1:length(MechAngle)

    if a==length(MechAngle)
    dLamda(length(MechAngle)) = dLamda(length(MechAngle)-1);
    else
    dLamda(a) = (Poles*L*nq/npp*1)*(F2(a+1)-F2(a));
    end
end
% dLamda = (Poles*L*nq/npp*1)*gradient(Az1,3);
% specLamda = squeeze(dLamda(8,idmaxT,:));
MotorEntity.Results.dLamda_A = dLamda;


%
% for n=1:(length(F2)-1) %F2 apo Synchronous_Rotation
%     Lamda_A(n) = Poles*L*nq/npp*1*(F2(n+1)-F2(n));
% end
% Lamda_A(length(F2)) = Lamda_A(length(F2)-1); 
% MotorEntity.Results.Lamda_A = Lamda_A;
% 
% for n=1:length(F3) %F3 apo Synchronous_Rotation
% Lamda_A1(n) = Poles*L*nq/npp*1*F3(n);
% end
%     plot(IEA,Lamda_A1)
% xlabel('Internal Electric Angle (IEA)');
% ylabel('Flux Linkage');
% 
% end

% for l=1:Layers
%     for m=1:length(PhaseMapping)
%         s1 = PhaseMapping(l,m);
%         s2 = {'PhaseA'};
%         s3 = {'PhaseNA'};
%         tf1 = strcmp(s1,s2);
%         tf2 = strcmp(s1,s3);
%         if [tf1,tf2] == [0,0]
%             kq(l,m) = 0;
%         else if tf1 == 1
%              kq(l,m) = 1;   
%         else if tf2 == 1
%              kq(l,m) = -1;   
%             end
%             end
%         end
%     end
% end

end