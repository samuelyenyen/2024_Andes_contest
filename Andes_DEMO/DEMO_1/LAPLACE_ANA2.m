clear
clc
n = 10;
N = 50;
xspace = linspace(0, 1, N);
yspace = linspace(0, 1, N);
[X, Y] = meshgrid(xspace, yspace);
Xgrid = [X(:), Y(:)];


x_axis = reshape(Xgrid(:,1), N, N);
y_axis = reshape(Xgrid(:,2), N, N);
% X = 0.5;
% Y = 0.5;


T1 = 0.1;
T2 = 1.0;
u = 0;
for i=1:n
    if mod(i,2)==1
        an = 2/1/sinh(i*pi*1/1)*(T1)/i/pi*(2);
        bn = 2/1/sinh(i*pi*1/1)*(T2)/i/pi*(2);
        cn = 2/1/sinh(i*pi*1/1)*(T1)/i/pi*(2);
        dn = 2/1/sinh(i*pi*1/1)*(T1)/i/pi*(2);
    else
        an = 0;
        bn = 0;
        cn = 0;
        dn = 0;
    end
    u = u + an*sin(i*pi*Y(:)).*sinh(i*pi*(1-X(:)))...
        +bn*sin(i*pi*Y(:)).*sinh(i*pi*X(:))...
        +cn*sin(i*pi*X(:)).*sinh(i*pi*(1-Y(:)))...
        +dn*sin(i*pi*X(:)).*sinh(i*pi*Y(:));
end
test_point = ceil(u*100);

fprintf('The analytical solution for Laplace at (0.5,0.5) is, [%.0f]  Degree of temperature(C)\n', test_point);
u = reshape(u, N, N);
x = reshape(Xgrid(:,1), N, N);
y = reshape(Xgrid(:,2), N, N);
surf(y, x, u, 'EdgeColor', 'none');
colorbar
view(2);