function [MotorEntity] = ABC_to_DQ_quantities(MotorEntity)
% initial parameters
IEA       = MotorEntity.Vectors.IEA;
MechAngle = MotorEntity.Vectors.MechAngle;
Current   = MotorEntity.Vectors.Current;
FF        = MotorEntity.Configuration.FillFactor;
PoleTurns = MotorEntity.Configuration.Winding.PoleTurns;
SPP       = MotorEntity.Configuration.Stator.Spp;
PhaseAMechanicalAxis = MotorEntity.Configuration.Winding.PhaseAMechanicalAxis; %@Create_Winding
Poles     = MotorEntity.Configuration.Poles;
zLength     = MotorEntity.Configuration.ActiveLength;


mo_clearblock;
mo_groupselectblock(401);
mo_groupselectblock(411);
mo_groupselectblock(421);
mo_groupselectblock(431);

A = mo_blockintegral(5);
B = A;
C = A;
MotorEntity.Results.A = A;
% grad_x_H = J
%% Id_Iq_Calculations
for k= 1:length(Current)
    for j= 1:length(IEA)
        for i= 1:length(MechAngle)
            %% Current
   
            %% Id Iq Calculations
            Ja = MotorEntity.Results.Ja(k,j,i);
            Jb = MotorEntity.Results.Jb(k,j,i);
            Jc = MotorEntity.Results.Jc(k,j,i);
            
            Ia = A*FF*Ja*10^6/PoleTurns;
            Ib = B*FF*Jb*10^6/PoleTurns;
            Ic = C*FF*Jc*10^6/PoleTurns;
            
            MotorEntity.Results.Ia(k,j,i) = Ia;
            MotorEntity.Results.Ib(k,j,i) = Ib;
            MotorEntity.Results.Ic(k,j,i) = Ic;
            
            % I_S = (rms(Ia,3)+rms(Ib,3)+rms(Ic,3))/3;
            % Id = cosd(IEA).*I_S(8,:);
            % Iq = sind(IEA).*I_S(8,:);
            theta = MechAngle(i) ;
            [d, q] = park_transform_abc_to_dq(Ia, Ib, Ic, -theta);
            MotorEntity.Results.Id(k,j,i) = d;
            MotorEntity.Results.Iq(k,j,i) = q;
            
            %% Flux ( MVP) 
%             FlxA = ((Poles/2)*PoleTurns*zLength/SPP)*MotorEntity.Results.Az1(k,j,i);
%             FlxB = -((Poles/2)*PoleTurns*zLength/SPP)*MotorEntity.Results.Az2(k,j,i);
%             FlxC = ((Poles/2)*PoleTurns*zLength/SPP)*MotorEntity.Results.Az3(k,j,i);
%             MotorEntity.Results.FlxA(k,j,i) = FlxA;
%             MotorEntity.Results.FlxB(k,j,i) = FlxB;
%             MotorEntity.Results.FlxC(k,j,i) = FlxC;
%             
%             [d, q] = park_transform_abc_to_dq(FlxA, FlxB, FlxC, -theta);
%             MotorEntity.Results.Flxd(k,j,i) = d;
%             MotorEntity.Results.Flxq(k,j,i) = q;
        end
    end
end

end