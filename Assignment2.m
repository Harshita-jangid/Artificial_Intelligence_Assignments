clc;
clear;
%initial and Goal state[mc Boat]
start=[3,3,0];
goal=[0,0,1];
%Possible boat movements
moves=[1 0 ; 2 0; 0 1; 0 2; 1 1];
queue={start};
visited=start;
parent=zeros(12,3);
found=false;
while ~isempty(queue)
    current=queue{1};
    queue(1)=[];
    if isequal(current, goal)
        found=true;
        break;
    end
    for i= 1:5
        m=moves(i,1);
        c=moves(i,2);
        if current(3)==0
            next=[current(1)-m,current(2)-c,1];
        else
            next=[current(1)+m,current(2)+c,0];
        end
        m=next(1);
        c=next(2);
        %check valid and safe state
        if m < 0 || m > 3 || c < 0 || c > 3
            continue;
        end
        if (m > 0 && m < c ) || ( 3 - m>0 && 3 - m<3-c)
            continue;
        end
        if ~ismember(next,visited,'rows')
            visited=[visited;next];
            queue{end+1}=next;
            parent(size(visited,1),:)= current;
        end
    end
end
%Display solution path
if found
    path=goal;
    current=goal;
    while ~isequal(current,start)
        index=find(ismember(visited,current,"rows"),1);
        current=parent(index,:);
        path=[current;path];
    end
    disp('step leftbank rightbank boat');
    for i = 1:size(path,1)
        m = path(i , 1);
        c = path(i,2);
        b = path(i,3);
        if b == 0
            boat = 'left';
        else
            boat = 'right';
        end
        fprintf('%2d ( %d,%d (%d,%d ) %s\n',...
            i-1,m,c,3-m,3-c,boat);
    end
else
    disp('no solution found');
end