function out=pooling(data,Adjacent)

[m,n,depth] = size(data);
M = m/Adjacent;
N = n/Adjacent;

% 向量化 pooling：把每个 Adjacent×Adjacent 的块 reshape 出来后在这两个维度上求和
data_reshaped = reshape(data, Adjacent, M, Adjacent, N, depth);  % Adj×M×Adj×N×K
tmp = sum(data_reshaped, 1);   % 1×M×Adj×N×K
tmp = sum(tmp, 3);             % 1×M×1×N×K
out = reshape(tmp, [M, N, depth]);

end
