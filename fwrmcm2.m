clear all; close all; clc;
addpath('rgbd/')

MethodType = 'rb_jcsa_rm'; % 'rb_jcsa_rm'; % 'rb_jcsa'; % 'rb_jcsd'; 
sc=2
% % 定义图像编号
image_num = 40;  % 这里修改一次数字即可
addpath('NYU')
% 基础路径
base_path = 'D:\NYU';
load_path='D:\实验\RMCM2\NYU';
% 使用字符串拼接来生成文件路径
standerd_label = imread(fullfile(base_path, 'nyu lablescrop',  sprintf('%d_lable.png', image_num)));

standerd_label = double(standerd_label(1:sc:end, 1:sc:end, :));

standerd_label_rgb = label2rgb(standerd_label);
figure(3), imshow(standerd_label_rgb);

unique_labels = unique(standerd_label);  % 获取所有不重复的标签值
num_labels = length(unique_labels);  % 获取标签的数量
k = 13;
% 创建一个从1到num_labels的映射，用来替换标签
label_map = containers.Map(unique_labels, 1:num_labels);

% 图像处理比例因子
sc = 2;

f = imread(fullfile(base_path, 'nyu imagecrop', sprintf('%d_rgb.png', image_num)));
colinfosc = double(f(1:sc:end, 1:sc:end, :));
% colinfosc = rgb2lab(colinfosc);
[r, c, d] = size(colinfosc);
f1 = normalizeandscale(double(reshape(colinfosc, r*c, d)));

% 加载深度法线数据
load(fullfile(load_path, sprintf('%d_depth_normals.mat', image_num)));
normalssc = normals(1:sc:end, 1:sc:end, :);
[r, c, d] = size(normalssc);
normal = reshape(normalssc, r*c, d);

% 加载点云数据
load(fullfile(load_path, sprintf('%d_depth_pointcloud.mat', image_num)));
% 点云
info3Dsc = pcloud(1:sc:end, 1:sc:end, :);
[r, c, d] = size(info3Dsc);
cloud = normalizeandscale(reshape(info3Dsc, r*c, d));

% 加载深度图像数据
data = imread(fullfile(base_path, 'nyu depthcrop', sprintf('%d_depth.png', image_num)));

depth=double(data)/1000;
% 处理后的点云
% ptCloud = reshape(pcloud,410*550,3);
% 
% gm = fitgmdist(ptCloud, k);
% gmmClusterIdx = cluster(gm, ptCloud); 
% q=reshape(gmmClusterIdx,410,550);
% q=q+1;
% q1=label2rgb(q);
%   pcloud=double(q1);
%   figure(3);
%   imshow(q1);
%  info3Dsc = pcloud(1:sc:end, 1:sc:end, :);
%  [r,c,d] = size(info3Dsc);
%  cloud = normalizeandscale(reshape(info3Dsc, r*c, d));




%%% SUN数据集
%  standerd_label=imread("D:\aka\SUNRGB-D\SUNRGB-D\train\crop_label\croplabel_04.png");
%  standerd_label=double(standerd_label(1:sc:end, 1:sc:end, :));
% 
% standerd_label_rgb=label2rgb(standerd_label);
% figure(3),imshow(standerd_label_rgb);
% 
% unique_labels = unique(standerd_label);  % 获取所有不重复的标签值
% num_labels = length(unique_labels);  % 获取标签的数量
% 
% % 创建一个从1到num_labels的映射，用来替换标签
% label_map = containers.Map(unique_labels, 1:num_labels);

% sc=2
% standerd_label=imread("D:\aka\SUNRGB-D\SUNRGB-D\train\crop_label\croplabel_176.png");
%  standerd_label=double(standerd_label(1:sc:end, 1:sc:end, :));
% 
% standerd_label_rgb=label2rgb(standerd_label);
% figure(3),imshow(standerd_label_rgb);
% 
% unique_labels = unique(standerd_label);  % 获取所有不重复的标签值
% num_labels = length(unique_labels);  % 获取标签的数量
% k=num_labels;
% % 创建一个从1到num_labels的映射，用来替换标签
% label_map = containers.Map(unique_labels, 1:num_labels);
% 
%  f=imread("D:\aka\SUNRGB-D\SUNRGB-D\train\crop_img\crop_img176.png");
% colinfosc = double(f(1:sc:end, 1:sc:end, :));
% %  colinfosc=rgb2lab(colinfosc);
% [r,c,d] = size(colinfosc);
% f1 = normalizeandscale(double(reshape(colinfosc, r*c, d)));
%  
%  
%  load("cropdepth_176_normals_SUN.mat");
%  normalssc = normals(1:sc:end, 1:sc:end, :);
%  [r,c,d] = size(normalssc);
%  normal = reshape(normalssc, r*c, d);
% 
% 
%  load("cropdepth_176_pointcloud_SUN.mat");
%  %点云
%  info3Dsc = pcloud(1:sc:end, 1:sc:end, :);
%  [r,c,d] = size(info3Dsc);
%  cloud = normalizeandscale(reshape(info3Dsc, r*c, d));
% 
%   data=imread("D:\aka\SUNRGB-D\SUNRGB-D\train\crop_depth\cropdepth_176.png");
% depth=double(data)/1000;
% % 处理后的点云
% ptCloud = reshape(pcloud,410*550,3);
% % k = 4;
% gm = fitgmdist(ptCloud, k);
% gmmClusterIdx = cluster(gm, ptCloud);
% q=reshape(gmmClusterIdx,410,550);
% q=q+1;
% q1=label2rgb(q);
%   pcloud=double(q1);
%   figure(3);
%   imshow(q1);
%  info3Dsc = pcloud(1:sc:end, 1:sc:end, :);
%  [r,c,d] = size(info3Dsc);
%  cloud = normalizeandscale(reshape(info3Dsc, r*c, d));
%  
% 
% 
allInfo.rgbImg = f;
allInfo.depImg = depth;
allInfo.imgNormals = pcloud;
  normal_n = (normal - min(normal(:))) / (max(normal(:)) - min(normal(:)));
  
combFeat= [f1,cloud,normal];
combFeat1= [f1,cloud,normal_n];

sds1 = reshape(combFeat1, [205, 275, 9]);
 img=double(sds1);
%% data  RMCM2
[N,D,~]=size(img);
q=2;

% img1=reshape(img,N*D,3);
% [N1,D1]=size(img1);
%% 参数 
cluster_num=k;            %聚类数
[m,n,depth]=size(img); %原图大小
adjacent_region=5;     %邻域大小
alpha = 0.7;
tic;
%% initial centers
centers=InitialCenters(img,m,n,depth,cluster_num);
% rng(1);
 W=ones(cluster_num,depth)/cluster_num;

%% AMRMCM2 二元关系构建（基于下采样 RGB 图像）
gray_threshold = 1;                         % 灰度差阈值
pad_size      = floor(adjacent_region/2);   % 扩充圈数

% 使用下采样 RGB 图像构造二元关系
img_rgb   = reshape(f1, [m, n, 3]);         % f1 为 r*c×3，下采样 RGB 特征
paded_img = padarray(img_rgb, [pad_size, pad_size], 'symmetric');
[R, sigmaR] = BinaryRelation(img_rgb, paded_img, pad_size, adjacent_region, gray_threshold, m, n);

%% iteration process（减少迭代次数以加快收敛）
max_iter=60;

% 预先展开特征用于距离与特征权重计算
img1=reshape(img,N*D,depth);
[N1,D1]=size(img1);
for iter=1:max_iter
    % 距离
    centers1=reshape(centers,[cluster_num,depth]);
    d=zeros(m,n,cluster_num);
    d1_1=zeros(cluster_num,m*n,depth);
    
    for i=1:cluster_num   
        % 前 6 维：带特征权重的欧氏距离
        d2(:,:,i)=sum((img(:,:,1:6)-centers(1,i,1:6)).^2.*reshape(W(i,1:6),[1,1,6]),3); 
        
        % 法线 3 维：基于余弦相似度的距离（按像素）
        normals_pix = img1(:,7:9);                 % N1×3
        center_norm = centers1(i,7:9);             % 1×3
        dot_nc = sum(normals_pix.*center_norm,2);  % N1×1
        norm_pix = sqrt(sum(normals_pix.^2,2));
        norm_c = norm(center_norm);
        cos_nc = dot_nc./(norm_pix*norm_c + eps);  % N1×1
        cos_nc = max(min(cos_nc,1),-1);
        d3_vec = 1 - cos_nc;                       % N1×1
        d3(i,:,:) = d3_vec;                        % cluster_num×N1×1

        % 特征权重用的逐维平方差（9 维）
        diff_fd = img1 - repmat(centers1(i,:),N1,1);   % N1×depth
        d1_1(i,:,:) = diff_fd.^2;                      % 按维度的欧氏距离平方
    end

    d1 = d1_1;                 % 用逐维欧氏距离支持特征权重学习
    d2 = minmax(d2);           % 归一化前 6 维距离
    
    d4 = reshape(d3,[205,275,cluster_num]);  % 法线视图距离
%   d4=minmax(d4);
    d = d2 + d4;               % 组合颜色/点云与法线距离
     
% for i = 1:cluster_num   
%     img1 = reshape(img, N*D, depth);  % 重塑图像数据，假设它是 N*D*depth 的维度
%     [N1, D1] = size(img1);  % 获取样本的数量和特征的维度
%     
%     % 计算欧式距离，并乘以权重W
%     % 使用类中心centers1(i, :) 和样本图像img1
%     % 这里 W(i, :) 是每个类中心的权重向量，长度为m
%     weighted_diff = (img1(:, 1:9) - repmat(centers1(i, 1:9), N1, 1)).^2; % 计算每个维度的平方差
%     
%     % 将权重W(i, :)应用到每个特征维度上
%     weighted_d1_1 = weighted_diff .* repmat(W(i, :), N1, 1); % 用权重调整每个维度的差异
%     
%     d1_1(i, :, :) = weighted_d1_1;  % 存储加权后的欧式距离
%     weighted_d1_2 = weighted_diff * W';
% end

% 将加权后的欧式距离合并为d
% d1_2=sum(d1_1,3);
% d1_3 = reshape(d1_2, [205, 275, k]);
% d = d1_3;

    %% AMRMCM2 风格的距离与隶属度更新
    % 上采样距离并按二元关系加权
    padded_d = paddmartix(d, adjacent_region, pad_size, m, n);
    U_rel    = padded_d .* sigmaR;

    % pooling 得到加权后的“距离”并做硬划分
    u = pooling(U_rel, adjacent_region);
    u(u==min(u,[],3))=1; 
    u(u~=1)=0;

    % 上采样 u 并基于 R 做关系加权平均，得到 UciR
    padded_u  = paddmartix(u, adjacent_region, pad_size, m, n);
    sigma_num = R .* padded_u;
    num       = pooling(sigma_num, adjacent_region);
    dom       = pooling(R, adjacent_region);
    UciR      = num ./ (dom + eps);

%% 特征权重
%     UciR1=reshape(UciR,[cluster_num,N1]);

    for j=1:cluster_num
        UciR1=reshape(UciR,[N1,cluster_num])';
        centers1=reshape(centers,[cluster_num,depth]);
%         d1(j,:,:)=(img1- repmat(centers1(j,:),N1,1).^2);
        W1(j,:) = (UciR1(j,:))*reshape(d1(j,:,:),[N1,D1]);
        W1(isinf(W1)) = 1/cluster_num;
        W1(isnan(W1))=1/cluster_num;
    end
        tmp1 = zeros(cluster_num,depth);
    for j=1:depth
        tmp2 = (W1./repmat(W1(:,j),1,depth)).^(1/(q-1));
        tmp2(tmp2==inf)=0;
        tmp2(isnan(tmp2))=0;
        tmp1=tmp1+tmp2;
    end


    W = 1./tmp1;
%     W(isinf(W)) = 1/cluster_num;
     W(isnan(W))=1;
    W(W==inf)=1;
    %% 类中心更新
    old_centers=centers;
    
    for i = 1:cluster_num
        UciR1=reshape(UciR,[N1,cluster_num]);
%         centers(1,i,:)=floor(sum(UciR1(:,i).*img1.*W(i,:).^q)./sum(sum(UciR1(:,i)*W(i,:).^q)));
%         centers(1,i,:)=floor(sum(UciR1(:,i).*img1)./sum(sum(UciR1(:,i))));
        centers(1,i,:)=sum(sum(UciR(:,:,i).*img))./sum(sum(UciR(:,:,i)));
        centers(centers==inf)=0;
        centers(isnan(centers))=0;
    end
    diff=sqrt(sum((old_centers-centers).^2,3));
    len=length(find(diff<=0.0001));
    if len==cluster_num
       fprintf('centers has stabilized \n');
       fprintf('iteration number is %d', iter);
       break;
    end
end
[~, label] = max(UciR, [], 3);
label = reshape(label, [m, n]);
A = reshape(img, [m*n, depth]);
centroids = permute(centers, [2 3 1]);
% db_index = DaviesBouldin(A,label,cluster_num, centroids);
% disp(db_index);
% elapsed_time = toc;
% disp(['所需时间：', num2str(elapsed_time), ' 秒']);
% RMCM2_result = Label_image(img, label);
% figure(2), imshow(RMCM2_result,'DisplayRange',[]);

b2 = GetLables(centroids,A);
   b1=reshape(b2,205,275);
%   b1=reshape(b2,214,281);
%   lableimg=reshape(lables,214,281);

lable_img=medfilt2(b1,[3,3]); 
lab=label2rgb(b1);
figure(3), imshow(lab);

 %% 区域合并
% post-processing

thOptions.thDivNormalMax = 2;
thOptions.thDivNormalMin = 1; %分隔度量阈值
thOptions.planarityTh = 0.9; % 平面性阈值
thOptions.thKappa = 5;
thOptions.edgeStrengthTh = 0.2; %边缘强度 来判断是否合并

opt.showLLH = 0;
opt.showIt = 0;
opt.numiter = 20;

display('Applying Post-processing ...');
bdry = seg2bdry_2(lable_img);
regImg = bwlabeln(~bdry);
rgbImg = f(1:2:end, 1:2:end, :);

[edges, tmp, neighbors, tmpLabImg] = seg2fragments(double(regImg), rgbImg, 10);


display('Applying Region-Megring method ...');
if(strcmp(MethodType, 'rb_jcsa_rm'))
    % Compute parameters of the distributions
    parNormal = getKappaWMM(combFeat(:,7:9), tmpLabImg(:));
    parColor = getParamsDivergenceGMM(combFeat(:,1:3), tmpLabImg(:));
    
    % Set initial parameters for the neighborhood regions
    rgnb.nbsegs = getRegionNeighbors(tmpLabImg);
    rgnb.Div_N = ones(length(rgnb.nbsegs))*5000;
    rgnb.Div_C = ones(length(rgnb.nbsegs))*5000;
    rgnb.KappaMerged = ones(length(rgnb.nbsegs)) * -20;
    
    % Update parameters for the neighborhood regions
    for i=1:length(rgnb.nbsegs)
        adjs = rgnb.nbsegs{i};
        adjEdges = cell(length(adjs),1);
        
        for j = 1:length(adjs)
            commonEdge = intersect(neighbors.segment_fragments{i}, neighbors.segment_fragments{adjs(j)});
            commIndx = [];
            for k=1:length(commonEdge)
                commIndx = [commIndx; fliplr(floor(edges{commonEdge(k)}))];
            end
            rgnb.adjEdges{i,adjs(j)} = commIndx;
            
            % Compute kappa after it is me rged with the neighbor cluster
            rgnb.KappaMerged(i,adjs(j)) = mergeKappaWMM(parNormal, [i,adjs(j)]);
            
            % Compute BD_normal among the neighbors
            rgnb.Div_N(i,adjs(j)) = parNormal.DLNF(i) - parNormal.DLNF(adjs(j)) - ( (parNormal.eta(i,:) - parNormal.eta(adjs(j),:)) * parNormal.theta_cl(adjs(j),:)');
            
            % Compute BD_color among the neighbors
            rgnb.Div_C(i,adjs(j)) = compute_Div_C(parColor, i, adjs(j));
        end
    end
    
    % Apply RM method
    img = getRAGMergeSegments(combFeat, tmpLabImg, thOptions, parNormal, parColor, rgnb, allInfo, sc, MethodType);
elseif(strcmp(MethodType, 'rb_jcsd_rm'))
    % Compute parameters of the distributions
    parNormal = getParamsVMFBD(combFeat(:,7:9), tmpLabImg(:));
    parColor = getParamsDivergenceGMM(combFeat(:,1:3), tmpLabImg(:));
    
    % Set initial parameters for the neighborhood regions
    rgnb.nbsegs = getRegionNeighbors(tmpLabImg);
    rgnb.Div_N = ones(length(rgnb.nbsegs))*5000;
    rgnb.Div_C = ones(length(rgnb.nbsegs))*5000;
    rgnb.KappaMerged = ones(length(rgnb.nbsegs)) * -20;
    
    % Update parameters for the neighborhood regions
    for i=1:length(rgnb.nbsegs)
        adjs = rgnb.nbsegs{i};
        adjEdges = cell(length(adjs),1);
        
        for j = 1:length(adjs)
            commonEdge = intersect(neighbors.segment_fragments{i}, neighbors.segment_fragments{adjs(j)});
            commIndx = [];
            for k=1:length(commonEdge)
                commIndx = [commIndx; fliplr(floor(edges{commonEdge(k)}))];
            end
            rgnb.adjEdges{i,adjs(j)} = commIndx;
            
            % Compute kappa after it is merged with the neighbor cluster
            rgnb.KappaMerged(i,adjs(j)) = mergeKappaVMFMM(parNormal, [i,adjs(j)]);
            
            % Compute BD_normal among the neighbors
            rgnb.Div_N(i,adjs(j)) = parNormal.DLNF(i) - parNormal.DLNF(adjs(j)) - ( (parNormal.eta(i,:) - parNormal.eta(adjs(j),:)) * parNormal.theta_cl(adjs(j),:)');
            
            % Compute BD_color among the neighbors
            rgnb.Div_C(i,adjs(j)) = compute_Div_C(parColor, i, adjs(j));
        end
    end
    
    % Apply RM method
    img = getRAGMergeSegments(combFeat, tmpLabImg, thOptions, parNormal, parColor, rgnb, allInfo, sc, MethodType);
else
    img = tmpLabImg;
end

display('Displaying segmentation results ...');
segres = label2rgb(assignRandomLabel(img));
% subplot(2, 3, [4:6]); imshow(segres); title('Segmented Image');
figure(4), imshow(segres); title('Segmented Image');
elapsed_time = toc;
disp(['所需时间：', num2str(elapsed_time), ' 秒']);
%% 指标
% standerd_label=imread("D:\NYU\nyu lablescrop\3_lable.png");
% standerd_label=double(standerd_label(1:sc:end, 1:sc:end, :));
% 
% unique_labels = unique(standerd_label);  % 获取所有不重复的标签值
% num_labels = length(unique_labels);  % 获取标签的数量
% 
% % 创建一个从1到num_labels的映射，用来替换标签
% label_map = containers.Map(unique_labels, 1:num_labels);
% 
% % 将 standerd_label 中的每个元素替换为新的连续标签
% for i = 1:numel(standerd_label)
%     standerd_label(i) = label_map(standerd_label(i))+1;
% end

A = reshape(img, [m*n, 1]); % 聚类标签结果
H=reshape(standerd_label,[m*n, 1]); % 标准标签
A=A+1;
H=H+1;
ACC=1-ErrorRate(H,A,cluster_num)/(m*n);
[ACC valid_external(H,A) nmi(H,A)] 

resizeScale = 320;
averageBoundaryError = 0;
averageRI = 0;
averageVOI = 0;
averageGCE = 0;
new_P = imresize(img,[205, 275],'nearest');
B1=imread("D:\NYU\nyu lablescrop\0_lable.png");
B=double((B1(1:sc:end, 1:sc:end, :)));
% filename2='lable1.mat'; %真实标签lable0：图一   lable2：图二
% load(filename2);
   
    %ground = label2rgb(B);
    %figure(4);
    %imshow(ground); title('groundTruth');

    superpixelLabels = [];
    imageCount = 1;
    
    % Comparison script
    totalBoundaryError = 0;
    sumRI = 0;
    sumVOI = 0;
    sumGCE = 0;

    [imageX, imageY] = size(new_P);
    [benchX, benchY] = size(B);
    benchLabels=B; 
    sampleLabels=new_P;

            
        % update the four error measures:        
        totalBoundaryError = totalBoundaryError + compare_image_boundary_error(benchLabels, sampleLabels);        
        [curRI,curGCE,curVOI] = compare_segmentations(sampleLabels,benchLabels);       
        sumRI = sumRI + curRI;
        sumVOI = sumVOI + curVOI;
        sumGCE = sumGCE + curGCE;        

    
    % update the averages... note that sumRI / length(imageLabelCell) is
    % equivalent to the PRI.
    averageBoundaryError = averageBoundaryError + totalBoundaryError ;
    averageRI = averageRI + sumRI ;
    averageVOI = averageVOI + sumVOI ;
    averageGCE = averageGCE + sumGCE ;

    disp(['Current err:  Boundary  RI  VOI  GCE:']);
    disp([num2str(averageBoundaryError/imageCount) '  ' num2str(averageRI/imageCount) ...
         '  ' num2str(averageVOI/imageCount) '  ' num2str(averageGCE/imageCount)]);

img_cluster=uint8(new_P );
truth_cluster=uint8(benchLabels);
PSNR=psnr(uint8(img_cluster), uint8(truth_cluster));
SSIM=ssim(truth_cluster,uint8(img_cluster));
disp(['峰值信噪比（PSNR） = ',num2str(PSNR)]);
disp(['结构相似度（SSIM） = ',num2str(SSIM)]);

%        tmp_fuse = (S_rm{L}.^w_rm) .* (P_pcm{L}.^w_pcm);
%         tmp_sum = sum(tmp_fuse, 2) + eps;
%         M_view{L} = tmp_fuse ./ tmp_sum;

        