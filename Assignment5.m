clc; clear;
start = 'CBA';
goal = 'ABC';

open = {start};             %Open List
parent = containers.Map;    %Stores the previous state
action = containers.Map;    %Stores which operation was performed
parent(start) = '';         %Inita state has no parent

step = 1;

while ~isempty(open)
    % Calculate Heuristic for every state in Open List
    h  = cellfun(@(x) sum(x ~= goal),open);
    [~, idx] = min(h);   % ~ ignores the actual minimum value
    % idx stores the position of minimum heuristic
    s = open{idx};      % select the best state
    open(idx) = [];     % remove selected state from openList 

    %Display current state and its heurstic value

    fprintf("Step %d : Current State  = %s , Heurisitc = %d\n",... 
        step, s, sum(s ~=goal));
    step = step + 1;    % Increase Step Counter
    if strcmp(s,goal)   % Check Wheather goal state is reached
        disp("Goal State Reached")
        break
    end

    for i = 1:length(s)-1  % Checks the adjacent position that can be swapped
        ns = s;
        %Swa adjacent letters
        ns([i i+1]) = ns([i+1 i]);
        if ~isKey(parent,ns)
            parent(ns) =  s; 
            action(ns) = sprintf("Swap %c and %c", ...
                s(i) , s(i+1)); %Store the action
            open{end+1} = ns;
        end
    end
end