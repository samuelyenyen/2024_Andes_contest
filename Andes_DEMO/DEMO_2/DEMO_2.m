clear
clc

fileID = fopen('../Diffusion.txt', 'r');
final_result = fscanf(fileID, '%f');
final_result = final_result*1000;

N = 20;
t = 1;  
lb = [0, -1, -1, -1];
ub = [1, 1, 1, 0.5];
xspace = linspace(lb(2), ub(2), N);
yspace = linspace(lb(3), ub(3), N);
zspace = linspace(lb(4), ub(4)*2, N);
[X, Y, Z] = meshgrid(xspace, yspace, zspace);
scatter3(X(:), Y(:), Z(:), 36, final_result, 'filled');


title('Time = 1' );
xlabel('X');
ylabel('Y');
zlabel('Z');
colormap(jet);  % 使用jet顏色映射


colorbar('Position', [0.92, 0.11, 0.02, 0.815]); % 調整位置和大小