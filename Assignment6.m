clc;
clear;
f = @(x) - (x - 3)^2 + 10;
x = 0;
step = 1;
while true  
    fx = f(x);
    left = f(x - 1);
    right = f(x + 1);
    fprintf("step %d : current x = %d  , f(x) = % .2f\n",step,x,fx);
    
    if left > fx
        x = x-1;
        disp("Moving To Left neighbour")
    elseif right > fx
        x = x+1;
        disp("Moving to right neighbour")
    else
        disp("No better neihbour found")
        disp("Local optimal reached")
        break
    end
    step = step+1;
end
fprintf("\n Final State : x = %d, f(x) = % .2f\n",x,f(x));