clear
clc
N = 50;
fileID = fopen('../Laplace.txt', 'r');
final_result = fscanf(fileID, '%f');
final_result = reshape(final_result, N, N);
final_result = final_result*100;
fclose(fileID);

tspace = linspace(0, 1, N);
xspace = linspace(0, 1, N);
[T, X] = meshgrid(tspace, xspace);
Xgrid = [T(:), X(:)];

t_axis = reshape(Xgrid(:,1), N, N);
x_axis = reshape(Xgrid(:,2), N, N);
figure;
surf(t_axis, x_axis, final_result, 'EdgeColor', 'none');
xlabel('$x$', 'Interpreter', 'latex');
ylabel('$y$', 'Interpreter', 'latex');
zlabel('$u_{\theta}(x, y)$', 'Interpreter', 'latex');
title('Solution of Laplace equation', 'Interpreter', 'latex');
view(2);
colorbar