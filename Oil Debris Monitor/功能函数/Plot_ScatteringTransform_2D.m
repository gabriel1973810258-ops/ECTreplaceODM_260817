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