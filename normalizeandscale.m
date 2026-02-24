function opvec = normalizeandscale(vector)
    % 获取向量列数
    numCol = size(vector, 2);
    
    % 处理全零或恒定值列
    for col = 1:numCol
        if all(vector(:,col) == 0) || (max(vector(:,col)) - min(vector(:,col)) < eps)
            % 对无效列设置为均匀分布的小随机值 (0.1-0.2范围)
            vector(:,col) = 0.1 + 0.1 * rand(size(vector,1),1);
        end
    end
    
    % 改进的归一化流程（确保非零）
    min_vals = min(vector);
    max_vals = max(vector);
    
    % 线性映射到 [0.1, 0.9] 区间（避免严格0或1）
    range = max_vals - min_vals;
    opvec = 0.1 + 0.8 * bsxfun(@rdivide, bsxfun(@minus, vector, min_vals), range);