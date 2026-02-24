# RMCM2 - RGB-D 图像分割算法

基于多视图聚类的 RGB-D 图像分割算法，融合颜色、点云和法线信息。

## 项目简介

本项目实现了一种改进的多视图聚类算法 (RMCM2)，用于 RGB-D 图像分割。算法结合了：
- RGB 颜色特征
- 深度点云特征
- 表面法线特征
- 区域合并后处理

## 文件结构

```
RMCM2/
├── fwrmcm2.m              # 主程序文件
├── fwrmcm2_y.m            # 另一个版本的主程序
├── normalizeandscale.m    # 归一化和缩放函数
├── InitialCenters.m       # 初始化聚类中心
├── BinaryRelation.m       # 构建二元关系
├── minmax.m              # 最小最大归一化
├── paddmartix.m          # 矩阵填充
├── pooling.m             # 池化操作
├── GetLables.m           # 获取标签
├── ErrorRate.m           # 错误率计算
├── valid_external.m      # 外部验证指标
├── nmi.m                 # 归一化互信息
├── compare_image_boundary_error.m  # 边界误差比较
├── compare_segmentations.m         # 分割结果比较
├── rgbd/                 # 区域合并相关函数目录
│   ├── assignRandomLabel.m
│   ├── compute_Div_C.m
│   ├── compute_Div_N.m
│   ├── getKappaWMM.m
│   ├── getParamsDivergenceGMM.m
│   ├── getPlanarityScore.m
│   ├── getRAGMergeSegments.m
│   ├── getRGBDGradient.m
│   ├── getRegionNeighbors.m
│   ├── mergeKappaWMM.m
│   ├── removeSmallObjectsFinally.m
│   ├── seg2bdry_2.m
│   ├── seg2fragments.m
│   └── ... (更多辅助函数)
└── NYU/                  # NYU 数据集（需自行下载）
```

## 环境要求

- MATLAB R2016b 或更高版本
- Image Processing Toolbox
- Statistics and Machine Learning Toolbox

## 数据集准备

本项目使用 NYU Depth Dataset V2。请按以下步骤准备数据：

1. 下载 NYU Depth Dataset V2
2. 将数据放置在合适的目录
3. 修改 `fwrmcm2.m` 中的路径配置：
   ```matlab
   base_path = '你的NYU数据集路径';
   load_path = '你的预处理数据路径';
   ```

## 使用方法

### 快速开始

1. 打开 MATLAB
2. 切换到项目目录
3. 运行主程序：
   ```matlab
   fwrmcm2
   ```

### 参数配置

在 `fwrmcm2.m` 中可以修改以下参数：

- `image_num` - 图像编号
- `sc` - 下采样比例因子
- `k` - 聚类数量
- `cluster_num` - 聚类数
- `adjacent_region` - 邻域大小
- `max_iter` - 最大迭代次数

## 主要功能

### 1. 多视图特征融合
- RGB 颜色特征 (3维)
- 点云坐标特征 (3维)
- 表面法线特征 (3维)

### 2. 自适应特征权重学习
算法自动学习不同特征维度的权重

### 3. 区域合并后处理
基于区域邻接图 (RAG) 的区域合并，提高分割质量

### 4. 多种评估指标
- 准确率 (ACC)
- 归一化互信息 (NMI)
- Rand Index (RI)
- Variation of Information (VOI)
- Global Consistency Error (GCE)
- 边界误差 (Boundary Error)
- 峰值信噪比 (PSNR)
- 结构相似度 (SSIM)

## 算法流程

1. 加载 RGB-D 数据（颜色、深度、法线、点云）
2. 特征提取与归一化
3. 初始化聚类中心
4. 构建二元关系矩阵
5. 迭代聚类：
   - 计算距离（欧式距离 + 余弦相似度）
   - 更新隶属度
   - 更新特征权重
   - 更新聚类中心
6. 区域合并后处理
7. 评估分割结果

## 注意事项

1. **路径配置**：运行前请确保修改了 `fwrmcm2.m` 中的数据路径
2. **内存要求**：处理大图像时需要足够的内存
3. **NYU 数据**：NYU/ 目录下的数据文件未包含在仓库中，需自行准备

## 参考文献

如果使用本代码，请引用相关文献。

## 许可证

本项目仅供学术研究使用。

## 联系方式

如有问题，请提交 Issue。
