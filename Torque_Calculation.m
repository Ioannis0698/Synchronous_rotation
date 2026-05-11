function[MotorEntity] = Torque_Calculation(MotorEntity,k,j,i)
%            T1(k,j,i)= L*mo_gapintegral('BC SlidingBand',0);
            T(k,j,i)= mo_gapintegral('BC SlidingBand',0); % T(i) me i einai h diakymansh rophs (plot) 
            MotorEntity.Results.T(k,j,i) = T(k,j,i);
end