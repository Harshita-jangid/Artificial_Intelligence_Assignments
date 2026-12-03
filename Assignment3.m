clc; clear;
start =[0,0];
goal = [2,0];
moves = {'fill A' , 'fill B', 'Empty A ', 'Empty B', ... 
    'pour A to B ', 'pour B to A'};
queue = {start};
visited =  start;
parent = zeros(20,1);
action = cell(20,1);
found = false;
while ~isempty(queue)
    current = queue{1};
    queue(1) = [];
    a = current(1);
    b = current(2);
    if isequal(current, goal)
        found = true;
        break;

    end
    nextStates = [
        4, b;
        a, 3;
        0, b;
        a, 0;
        a - min(a, 3 - b), b + min(a, 3 - b);
        a + min(b, 4 - a), b - min(b , 4 - a)
        ];
    for i = 1:6
        next = nextStates(i, :);
        if ~ismember(next,visited,"rows")
            visited = [visited; next];
            queue{end + 1} = next;
            n = size(visited , 1);
            parent(n) = find(ismember(visited, current, "rows"), 1);
            action{n} = moves{i};
        end 
    end 
end 
if  found
    path = find(ismember(visited,goal, "rows"),1);
    while parent(path(1)) ~= 0
        path = [parent(path(1)),path];
    end 

    disp('step operations   A B');
    for i = 1:length(path)
        s = visited(path(i), :);
        if i == 1
            op = 'Initial';
        else 
            op = action{path(i)};
        end 
        fprintf('%2d  %-13s %d %d\n',i -1 , op, s(1), s(2));
    end
else
    disp('no solution found ');
end 

    