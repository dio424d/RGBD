function padded_martix=paddmartix(martix,adjacent_region,pad_size,m,n)

%扩充
martix=padarray(martix,[pad_size,pad_size],'replicate');
    
%（按照邻域大小上采样 ）； 
padded_martix=zeros(adjacent_region*m,adjacent_region*n,size(martix,3));

for i=1:m
    d_x=i+pad_size;      %d中（i，j）点在d_padded中对应的的行坐标，即d中i对应d_padded中d_x
    for j=1:n
       d_y=j+pad_size;  %d中（i，j）点在d_padded中对应的的列坐标，即d中j对应d_padded中d_y
        D_x=i*adjacent_region-pad_size;  %与d_x，d_y含义相似，只不过对应在D中
        D_y=j*adjacent_region-pad_size;  %与d_x，d_y含义相似，只不过对应在D中
        %完成从d1_padded，d2_padded到D1,D2的值的转移
        padded_martix(D_x-pad_size:D_x+pad_size,D_y-pad_size:D_y+pad_size,:)=martix(d_x-pad_size:d_x+pad_size,d_y-pad_size:d_y+pad_size,:);      
    end
end

end
