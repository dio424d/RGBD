function lables = GetLables(centers,data)
[x,y] = size(data);
[m,n] = size(centers);
for i=1:x
    for j=1:m
        dist(j)=distfcm(centers(j,:), data(i,:));
    end
    [value,index]=min(dist);
    lables(i)=index;
end
lables=lables';


