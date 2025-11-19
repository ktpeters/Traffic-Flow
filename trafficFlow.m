function [newPos, newVel] = trafficFlow(n, Pos, Vel, Pr, v_max)
    newPos=[];
    newVel=[];
% for loop?
    for i=1:n
        %acceleration
        Vi=min(Vel(i)+1, v_max);
        %slow down
        if i==1
           Vi=Vi; %could also just do if i~= 1 and then else, but this is easier to read I feel
        else
        Vi=min(Vi, abs(Pos(i-1)-Pos(i))-1); 
        end
        %randomization
        if Vi>=1 && Pr(i)>=0.5
            Vi=Vi-1;
        else
            Vi=Vi;
        end
        %car motion
        Pi= Pos(i)+Vi;
       newPos(i)= Pi;
       newVel(i)=Vi;
    end

end