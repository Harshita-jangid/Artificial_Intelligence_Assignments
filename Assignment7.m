clc;
clear;
f = @(x) - (x - 3)^2 + 10;
current = 0;                                                         
step = 1;
while true  
    %current value
    current_value = f(current);
    %generate neighbours
    neighbours = [current-1 , current + 1];
    values = [f(neighbours(1)) , f(neighbours(2))];
     %display current state
     fprintf("Step %d\n",step);
     fprintf("Current State : x = %d , f(x) = % .2f\n", current , current_value);
     fprintf("Neighbour x = %d , f(x) = % .2f\n", neighbours(1) , values(1));
     fprintf("Neighbour x = %d , f(x) = % .2f\n", neighbours(2) , values(2));

     %find best neighbours
     [best_value , idx] = max(values);
     if best_value > current_value
         current = neighbours(idx);
         disp("Moving to the best Neighbour (steepest ascent)")
     else
         disp("No Better neighbour Found")
         disp("Local optimum Reached")
         break;
     end
     step = step + 1;
end
fprintf("\nFinal State : x = %d , f(x) = %.2f\n" , current , f(current));
    