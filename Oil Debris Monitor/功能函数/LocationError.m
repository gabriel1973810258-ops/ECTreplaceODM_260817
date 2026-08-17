%% 定位误差计算 (LE)
% 参数定义
Lc = 3; % 特征长度：圆柱体的高为3m

% 1. 定义预设图形的中心坐标 zt (请根据你的仿真设置修改以下真实值)
% 假设左侧球心在 [-0.5, 0.5, 1.5], 右侧球心在 [0.5, -0.5, 1.5]
zt_left  = [-0.4, -0.4, 2.5]; 
zt_right = [0.4, 0.4, 2.5];

% 2. 将空间点 xvec 划分为左侧和右侧 (依据 x+y=0 平面)
% 平面方程 x+y=0，左侧通常指 x+y < 0，右侧指 x+y > 0
idx_left  = (xvec(:,1) + xvec(:,2)) < 0;
idx_right = (xvec(:,1) + xvec(:,2)) > 0;

% 提取对应区域的介电常数和坐标
epsilon_left  = Relative_epsilon(idx_left);
coords_left   = xvec(idx_left, :);

epsilon_right = Relative_epsilon(idx_right);
coords_right  = xvec(idx_right, :);

% 3. 寻找重建图形的中心坐标 zr (介电常数最大值点)
[~, max_idx_l] = max(epsilon_left);
zr_left = coords_left(max_idx_l, :);

[~, max_idx_r] = max(epsilon_right);
zr_right = coords_right(max_idx_r, :);

% 4. 根据公式 (11) 计算 LE
% 使用 norm(a-b, 2) 计算二范数距离
LE_left  = norm(zr_left - zt_left, 2) / Lc;
LE_right = norm(zr_right - zt_right, 2) / Lc;

%% 打印结果
fprintf('--- 定位误差计算结果 ---\n');
fprintf('左侧目标: zr=[%.3f, %.3f, %.3f], LE=%.4f\n', zr_left, LE_left);
fprintf('右侧目标: zr=[%.3f, %.3f, %.3f], LE=%.4f\n', zr_right, LE_right);