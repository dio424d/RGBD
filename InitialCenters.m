function centers=InitialCenters(img,m,n,depth,cluster_num)
centers = zeros(1,cluster_num,depth);
for i=1:cluster_num
    x=randi(m);
    y=randi(n);
    centers(1,i,:)=img(x,y,:);
end
end


%% 均分16等份之后取均值最大的块中与均值最接近的点为第一个类中心；取均值最小的块中与均值最接近的点为第二类中心
% block_height=floor(m/4);block_width=floor(n/4);
% blocks=zeros(4,4,3);
% for i=1:4
%     for j=1:4
%         start_row = (i - 1) * block_height + 1;
%         end_row = i * block_height;
%         start_col = (j - 1) * block_width + 1;
%         end_col = j * block_width;
%         blocks(i,j,:)=mean(mean(img(start_row:end_row,start_col:end_col,:)));
%     end
% end
% 
% [blockmax_row,blockmax_col]=find(sum(blocks,3)==max(max(sum(blocks,3))));
% [blockmin_row,blockmin_col]=find(sum(blocks,3)==min(min(sum(blocks,3))));
% %%
% maxsrow = (blockmax_row - 1) * block_height + 1;
% maxerow = blockmax_row * block_height;
% maxscol = (blockmax_col - 1) * block_width + 1;
% maxecol =blockmax_col * block_width;
% IM=10000*ones(m,n,depth);IM(maxsrow:maxerow ,maxscol:maxecol,:)=1;
% IM=IM.*img; justice=sqrt(sum((IM-blocks(blockmax_row,blockmax_col,:)).^2,3));
% [r,c]=find(justice==min(min(justice)));
% centers(1,1,:)=img(r(1),c(1),:);
% %%
% minsrow = (blockmin_row - 1) * block_height + 1;
% minerow = blockmin_row * block_height;
% minscol = (blockmin_col - 1) * block_width + 1;
% minecol = blockmin_col * block_width;
% IM=10000*ones(m,n,depth);IM(minsrow:minerow ,minscol:minecol,:)=1;
% IM=IM.*img;justice=sqrt(sum((IM-blocks(blockmin_row,blockmin_col,:)).^2,3));
% [r,c]=find(justice==min(min(justice)));
% centers(1,2,:)=img(r(1),c(1),:);