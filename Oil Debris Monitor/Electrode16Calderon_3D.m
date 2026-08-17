%% 本代码基于钟学长单表面成像修改
clc
clear
close all

epsilon0=8.854e-12;
% background_epsilon=2.2;
background_epsilon=0;
%% 加载仿真数据
addpath('D:\桌面\Oil Debris Monitor\mat');
% savepath;
load MetalAir7Electrode16.mat
load EmptyElectrode16.mat

delta_q=q_measure-q_empty;
%% 准备三维复频域kvec和avec，频域中心参考点为原点
%SingleSphere:0.8，1，0.05；
Rt = 2.25;   %截断半径。
Trunc_max = 3;   %k域最大半径。
if Rt>Trunc_max
    error('The runction radius Rt must be less than the maximum radius Trunc_max');
end
dk = 0.05;  %频域取点维度
tmp = -Trunc_max+dk/2:dk:Trunc_max-dk/2;
[X, Y] = meshgrid(tmp, tmp);
node_k_cart = [X(:), Y(:)];
R = sqrt(node_k_cart(:,1).^2 + node_k_cart(:,2).^2 );
node_k_cart = node_k_cart(R <= Rt,:);   %取|k|<Rt的内点，舍弃|k|>Rt外点
node_a_cart = [-node_k_cart(:,2),node_k_cart(:,1)];  %计算与k域点相互垂直的点,cart2sph返回的俯仰角与日常使用的不同
% scatter3(node_k_cart(:,1),node_k_cart(:,2));%结点可视化
kvec = node_k_cart;
avec = node_a_cart;


%% 加载电极位置坐标
S = 1;
excel_file = '二维电极坐标.xlsx';
excel_sheet = '16电极坐标';

% 读取Excel
tbl = readtable(excel_file, ...
    'Sheet', excel_sheet, ...
    'VariableNamingRule', 'preserve');

% 提取第2列(X)和第3列(Y)，共8个电极
elecs = tbl{1:16, 2:3};

% 数据有效性校验
elecs(~isfinite(elecs)) = 0;

% 电极数量
N_elec = size(elecs,1);

fprintf('成功读取%d个电极坐标\n', N_elec);


%% 计算CGO解构成的矩阵E
% E1=exp(1i*pi*(kvec*elecs.')+pi*(avec*elecs.'));  % exp(1i*pi*conj(k)*x)
% E2=exp(1i*pi*(kvec*elecs.')-pi*(avec*elecs.'));  % exp(1i*pi*k*conj(x))
%论文公式
E1=exp(1i*pi*(kvec*elecs.')-pi*(avec*elecs.'));  % exp(1i*pi*conj(k)*x)
E2=exp(1i*pi*(kvec*elecs.')+pi*(avec*elecs.'));  % exp(1i*pi*k*conj(x))



%% 计算散射变换t(k)
texp = S*diag(E1*delta_q*E2.');
Fk   = (dk^3)*(1/(2*pi*pi))*texp./(kvec(:,1).^2 + kvec(:,2).^2 );

% 绘制散射变换 |t(k)| 三维地形图
plot_scatter_transfo = false;
if plot_scatter_transfo
    figure;
    Nk = 200;
    kx = linspace(-Rt,Rt,Nk);
    ky = linspace(-Rt,Rt,Nk);
    [KX,KY] = meshgrid(kx,ky);
    % 插值散射变换模值
    T_abs = griddata(...
        kvec(:,1),...
        kvec(:,2),...
        abs(texp),...
        KX,...
        KY,...
        'natural');
    % 圆形截断
    T_abs(KX.^2+KY.^2>Rt^2)=NaN;
    % 高度归一化（增强地形起伏）
    T_height = T_abs ./ max(T_abs(:));
    % 绘制三维地形
    surf(KX,KY,T_height,...
        'EdgeColor','none');
    % 不使用axis equal，否则高度被压扁
    axis tight;
    % 增强高度比例
    zlim([0 1]);
    view(45,40);
    xlabel('$k_x$','Interpreter','latex');
    ylabel('$k_y$','Interpreter','latex');
    zlabel('$|t(k)|$ (normalized)','Interpreter','latex');
    title('3D Distribution of Scattering Transform');
    colormap(jet);
    colorbar;
    % 光照增强
    camlight;
    lighting gouraud;
end
%% 空间域取点，空间域取点中心为所有电极中心（0，0，1.5）
dxvec = 0.02;
[dx,dy] = deal(dxvec);
lenx = 2;
leny = 2;
[X, Y] = meshgrid(-lenx/2+dx/2:dx:lenx/2-dx/2, -leny/2+dy/2:dy:leny/2-dy/2);
xvec = [X(:), Y(:)];


%% 傅里叶变换求解delta_sigma
for i=1:length(xvec)
    ee = exp(-2*pi*1i*(xvec(i,1)*kvec(:,1)+xvec(i,2)*kvec(:,2)));
    recon(i,1)=sum(Fk.*ee);
end
delta_epsilon = -real(recon)/epsilon0;
Relative_epsilon=background_epsilon+delta_epsilon;
Relative_epsilon=Relative_epsilon/max(abs(Relative_epsilon));
%% 绘制相对介电常数分布

% 将一维结果恢复为二维矩阵
Relative_epsilon_img = reshape(Relative_epsilon, size(X));
% 圆形区域外不显示
Relative_epsilon_img(X.^2 + Y.^2 > 1) = NaN;

figure;
pcolor(X, Y, Relative_epsilon_img);
shading interp;          % 平滑显示
axis equal;
axis tight;
colormap(jet);
colorbar;
xlabel('x');
ylabel('y');
title('Reconstructed Relative Permittivity');


% %% 标记最大值位置
% % 将一维结果恢复为二维矩阵
% Relative_epsilon_img = reshape(Relative_epsilon, size(X));
% 
% % 圆形区域外设置为 NaN
% Relative_epsilon_img(X.^2 + Y.^2 > 1) = NaN;
% 
% % 找到最大值
% [max_epsilon, max_idx] = max(Relative_epsilon_img(:), [], 'omitnan');
% 
% % 获取最大值对应的行、列索引
% [row_max, col_max] = ind2sub(size(Relative_epsilon_img), max_idx);
% 
% % 获取最大值对应的空间坐标
% x_max = X(row_max, col_max);
% y_max = Y(row_max, col_max);
% 
% % 输出结果
% fprintf('Relative_epsilon 最大值 = %.6f\n', max_epsilon);
% fprintf('最大值坐标：(x, y) = (%.6f, %.6f)\n', x_max, y_max);
% %圆形区域外不显示
% Relative_epsilon_img(X.^2 + Y.^2 > 1) = NaN;
% 
% figure;
% 
% pcolor(X, Y, Relative_epsilon_img);
% shading interp;          % 平滑显示
% axis equal;
% axis tight;
% 
% colormap(jet);
% colorbar;
% 
% xlabel('x');
% ylabel('y');
% title('Reconstructed Relative Permittivity');
% 
% hold on;
% % figure;
% pcolor(X, Y, Relative_epsilon_img);
% shading interp;
% axis equal;
% axis tight;
% colormap(jet);
% colorbar;
% xlabel('x');
% ylabel('y');
% title('Reconstructed Relative Permittivity');
% hold on;
% plot(x_max, y_max, 'kp', ...
%     'MarkerSize', 12, ...
%     'MarkerFaceColor', 'w');
% 
% % 标注坐标和数值
% text(x_max, y_max, ...
%     sprintf('Max = %.3f\n(x, y) = (%.2f, %.2f)', ...
%     max_epsilon, x_max, y_max), ...
%     'Color', 'k', ...
%     'FontSize', 10, ...
%     'FontWeight', 'bold', ...
%     'VerticalAlignment', 'bottom', ...
%     'Interpreter', 'none');
% hold off;