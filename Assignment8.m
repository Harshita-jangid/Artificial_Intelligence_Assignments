6clc; clear;
%graph(Adjacency list)
graph.A = {'B', 'C'};   % a is connected to b and c
graph.B = {'D'};
graph.C = {'E'};
graph.D = {'G'};
graph.E = {'G'};
graph.G = {};          % g has no neighbours

%Heuristic values
h.A = 6; h.B = 4; h.C = 5;
h.D = 2 ; h.E = 3 ; h.G = 0;

start = 'A';
goal = 'G';

open = {start};
parent =containers.Map;
parent(start) = '';
disp("Best First Search Traversal : ")

while ~isempty(open)
    %select node with minimum heuristic value
    hvals  = cellfun(@(x) h.(x) , open);  %get heuristic values of open list nodes
    [~,idx] = min(hvals);    % find position of minimum heuristic
    current = open{idx};     % select the best node
    open(idx) = [];          % remove selected node from open list
    disp(["Expanding Node : " current]);

    if strcmp(current,goal)
        break;
    end

    %expand neighbours 
    for i = 1:length(graph.(current))  %visit all the neighbours
        child = graph.(current){i};

        if ~isKey(parent, child)
            parent(child) = current;
            open{end + 1} = child;
        end
    end
end
 disp("Final Path from Start to goal: ")
 path = {};      %create an empty cell array for storing the path
 s = goal;
 while ~isempty(s)    %continue until the start node is reached
     path{end + 1} = s;   %store the current node in the path
     s = parent(s);       %move to the parent node
 end

 path = fliplr(path);   % Reverse path to get start - to-goal order
 disp(path)     % display the final path




