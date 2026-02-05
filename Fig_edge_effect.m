data = readmatrix('edge_effect.xlsx');
close all;
n = 21;
R = 10;
h = 0.1;
G = 1;

figure('Position', [100, 100, 280, 240])

v = 0.3;
w = linspace(0,1,1000);
F = 2*(2+w).*w./3./(1+w).^(5/3) + 2*(1+v)/(3*(1-2*v)).*w;

plot(w,F,'--',Linewidth= 1,Color='black');hold on;

plot(data(1:n,1),data(1:n,6)./(pi*R^2*G),Marker='o',LineStyle='none',LineWidth=1,MarkerEdgeColor='black');hold on;
plot(data(1:n,1),data(1:n,7)./(pi*R^2*G),Marker='^',LineStyle='none',LineWidth=1,MarkerEdgeColor='black');hold on;
plot(data(1:n,1),data(1:n,8)./(pi*R^2*G),Marker='s',LineStyle='none',LineWidth=1,MarkerEdgeColor='black');hold on;

L=legend('Leading-order theory','$R/h = 10^1$','$R/h = 10^2$','$R/h = 10^3$',Location='northwest',Interpreter='latex');
L.Box = 'off';
xlabel('$\delta/h$',Interpreter='latex')
ylabel('$F/(\pi GR^2)$',Interpreter='latex')

figure('Position', [100, 100, 180, 240])
v = 0.3;
w = data(1:n,1);
F = 2*(2+w).*w./3./(1+w).^(5/3) + 2*(1+v)/(3*(1-2*v)).*w;

semilogy(data(1:n,1),abs((data(1:n,6)-F.*(pi*R^2*G))./data(1:n,6)),Marker='o',LineStyle='none',LineWidth=1,MarkerEdgeColor='black');hold on;
semilogy(data(1:n,1),abs((data(1:n,7)-F.*(pi*R^2*G))./data(1:n,7)),Marker='^',LineStyle='none',LineWidth=1,MarkerEdgeColor='black');hold on;
semilogy(data(1:n,1),abs((data(1:n,8)-F.*(pi*R^2*G))./data(1:n,8)),Marker='s',LineStyle='none',LineWidth=1,MarkerEdgeColor='black');hold on;


ylim([-0.1,0.1]);
xlabel('$\delta/h$',Interpreter='latex')
ylabel('$|F_\mathrm{Theory}-F_\mathrm{Practical}|/|F_\mathrm{Practical}|$',Interpreter='latex')
