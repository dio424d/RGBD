function [R,sigmaR]=BinaryRelation(img,paded_img,pad_size,adjacent_region,gray_threshold,Row,Col)
img=reshape(img,Row*Col,3);
covimg=cov(double(img));
inv_covimg = inv(covimg);                                        % 预先计算协方差矩阵的逆，后面重复使用
R=zeros(adjacent_region*Row,adjacent_region*Col);                 %二元关系矩阵，大小为：原矩阵尺寸*窗口领域大小  
sigmaR=zeros(adjacent_region*Row,adjacent_region*Col);            %二元关系矩阵，用于存储算uci分式的，另写出来
      
for i=1:Row
    x=pad_size+i;                                           % 在paded_img中，原图像矩阵数据点（i，j）所对应的数据点的行坐标
    R_x=i*adjacent_region-pad_size;                         %在二元关系矩阵中，原图像矩阵数据点（i，j）所对应数据点的行坐标
    for j=1:Col
        y=pad_size+j;                                       % 在paded_img中，原图像矩阵数据点（i，j）所对应的数据点的列坐标
        R_y=j*adjacent_region-pad_size;                     %在二元关系矩阵中，原图像矩阵数据点（i，j）所对应数据点的列坐标
        %判断像素灰度值差是否满足阈值约束
        %% 马氏（优化版：直接计算每个邻域像素的马氏距离）
        window = paded_img(x-pad_size:x+pad_size,y-pad_size:y+pad_size,:)-paded_img(x,y,:);
        window = reshape(window,adjacent_region*adjacent_region,3);     % (Adj^2)×3
        tmp    = window * inv_covimg;                                   % (Adj^2)×3
        justice_vec = sqrt(sum(tmp .* window, 2));                      % 每个邻域像素到中心的马氏距离
        justice = reshape(justice_vec,adjacent_region,adjacent_region);

        %% 欧式
%         justice=sqrt(sum((paded_img(x-pad_size:x+pad_size,y-pad_size:y+pad_size,:)-paded_img(x,y,:)).^2,3));
  
        justice(justice<=gray_threshold)=1;           %小于gray_threshold的置为1，即表示有二元关系
        justice(justice~=1)=0;                        %大于gray_threshold的置为0，即表示无二元关系
        R(R_x-pad_size:R_x+pad_size,R_y-pad_size:R_y+pad_size)=justice;       %将justice这个0-1矩阵放到对应的二元关系矩阵R中
        
        L=sum(sum(justice));                      %求出justice中1的数目
        justice=justice./L;                       %每层justice1的总数，得到比例
        %这个地方可以再加其他的约束条件
        sigmaR(R_x-pad_size:R_x+pad_size,R_y-pad_size:R_y+pad_size)=justice;    % 将上述justice的比例矩阵放到sigma的对应位置
    end
end
% 因为对于边界上的点来说，和其有二元关系的只能是图像内侧的部分点，而在邻域构造中，还是给了它与非边界点一样的邻域，
% 所以构造R之后要把R和sigmaR外围的扩展的那几圈置零（将扩充的pad_size圈数据置零）
R(1:pad_size,:)=0;R(end-pad_size+1:end,:)=0;R(:,1:pad_size)=0;R(:,end-pad_size+1:end)=0;
sigmaR(1:pad_size,:)=0;sigmaR(end-pad_size+1:end,:)=0;sigmaR(:,1:pad_size)=0;sigmaR(:,end-pad_size+1:end)=0;

%% 二元关系调位置
% sigmaR中每个adjacent_region*adjacent_region大小的块含义是，这个与该块中心像素点具有二元关系的像素点的相对位置，
% 数值含义是，与该块中心像素点具有二元关系的像素点的总数分之一，即比重，所以下面要把这些相对位置上的像素点他们自己数值拿过来放到现在这个位置
% 因为现在每个块里放的都是中心点k的数据，即1/sigma(Rkt) (t=1--m*n)
% 假设这个块里面与中心点k有二元关系的点为k+1,则在它的位置上我们要把原来的‘1/sigma(R kt) ’替换为 ‘1/sigma(R k+1t) ’  (t=1--m*n)
% 对于R的操作也是一样，只不过sigmaR替换的是比重，而R替换的是0-1关系；

for i=1:Row
    x=i*adjacent_region-pad_size;          %原图像矩阵中（i，j）点在R和sigmaR中对应的行坐标，即原图像中的i对应R和sigma中的x
    for j=1:Col
        y=j*adjacent_region-pad_size;      %原图像矩阵中（i，j）点在R和sigmaR中对应的列坐标，即原图像中的i对应R和sigma中的y
        % 依次自左至右，自上而下滑动选取R&sigmaR中每个不重叠的adjacent_region*adjacent_region块
        current_R=R(x-pad_size:x+pad_size,y-pad_size:y+pad_size);  
        %idx_x,idx_y分别代表在每个adjacent_region*adjacent_region块内值不为零的元素的坐标
        [idx_x,idx_y]=find(current_R~=0); 
        
        
        for it=1:length(idx_x)

            %不为零元素相对于中心元素的位置用direction_x，direction_y表示；
            %direction_x=1则行数加一，即在中心点下方；direction_x=-1则行数减一，即在中心点上方一行；direction_y在列上的类同
            direction_x=idx_x(it)-ceil(adjacent_region/2); 
            direction_y=idx_y(it)-ceil(adjacent_region/2);

            % 根据上面相对的位置，通过放缩变化，找对应的点
            current_x=(i+direction_x)*adjacent_region-pad_size;
            current_y=(j+direction_y)*adjacent_region-pad_size;

            %如5*5邻域构造之后对于行方向上第2个5*5的块，它的第一列的位置放缩之后已经超过R和sigmaR的范围了，所以这种一律用边界上的值代替
            if current_x<=0 || current_x > Row*adjacent_region
                current_x=1;
            end

            if current_y<=0 || current_y > Col*adjacent_region
                current_y=1;
            end

            R(x+direction_x,y+direction_y)=R(current_x,current_y);
            sigmaR(x+direction_x,y+direction_y)=sigmaR(current_x,current_y);
        end
    end
end

end