figure('Position', [100, 100,400,200])
% set(gco, 'FontSize', 10)
%set(gcf,'Color','none');
%set(gca,'Color','none');

c = parula(20);
R = 10;
h = 0.1;
G = 1;
nu = 0.3;

Gamma_NH_1 = logspace(-5.5,-3,6);
F_NH_1 = [1.84378e-4,6.2294e-4,1.98134e-3,6.32105e-3,2.01281e-2,6.35957e-2];
delta_NH_1 = [6e-4,4e-4,0,2e-4,4e-4,0];

Gamma_NH_10 = logspace(-5.5,-2,8);
F_NH_10 = [7.42904e-5,4.57749e-4,1,6.40671e-3,2.02049e-2,6.48295e-2,0.203674,0.647871];
delta_NH_10 = [6e-4,8e-4,1,4e-4,6e-4,2e-4,2.4e-3,2.6e-3];

Gamma_MR_1 = logspace(-5.5,-3,6);
F_MR_1 = [1.77156e-4,6.30135e-4,1.98133e-3,6.32091e-3,2.01277e-2,6.35935e-2];
delta_MR_1 = [8e-4,0,0,-2e-4,4e-4,0];

Gamma_MR_10 = logspace(-5.5,-2,8);
F_MR_10 = [9.06414e-6,3.89228e-4,1,6.42619e-3,1.99618e-2,6.41555e-2,2.03399e-1,0.644811];
delta_MR_10 = [0,8e-4,1,0,-2e-4,-8e-4,2.6e-3,2.8e-3];

Gamma_AB_1 = logspace(-5.5,-3,6);
F_AB_1 = [2.00687e-4,6.30132e-4,1.98134e-3,6.32105e-3,2.01277e-2,6.35926e-2];
delta_AB_1 = [0,0,0,-2e-4,4e-4,0];

Gamma_AB_10 = logspace(-5.5,-2,8);
F_AB_10 = [1.03359E-4,5.53032E-4,2.03768E-3,6.4261E-3,2.01942E-2,6.41409E-2,2.03249E-1,6.45156E-1];
delta_AB_10 = [6e-4,6e-4,0,0,6e-4,-8e-4,2.8e-3,2.6e-3];

% c1 = [1 0.5 0];
% c2 = 'green';
c1 = [242 242 242]/255;
c2 = [255 192 0]/255;

ms = 6;
loglog(1/G./h,1/(2*pi*G*h*R),'o','MarkerSize',ms,'MarkerEdgeColor','black',LineWidth=0.8);hold on
loglog(1/G./h,1/(2*pi*G*h*R),'^','MarkerSize',ms,'MarkerEdgeColor','black',LineWidth=0.8);hold on
loglog(1/G./h,1/(2*pi*G*h*R),'s','MarkerSize',ms,'MarkerEdgeColor','black',LineWidth=0.8);hold on
loglog(1/G./h,1/(2*pi*G*h*R),'*','MarkerSize',ms,'MarkerFaceColor','blue','MarkerEdgeColor',c2,LineWidth=0.8);hold on
loglog(1/G./h,1/(2*pi*G*h*R),'*','MarkerSize',ms,'MarkerFaceColor','cyan','MarkerEdgeColor',c1,LineWidth=0.8);hold on


loglog(Gamma_NH_10./G./h,F_NH_10./(2*pi*G*h*R),'o','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(Gamma_NH_1./G./h,F_NH_1./(2*pi*G*h*R),'o','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.8);hold on
loglog(Gamma_MR_10./G./h,F_MR_10./(2*pi*G*h*R),'^','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(Gamma_MR_1./G./h,F_MR_1./(2*pi*G*h*R),'^','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.8);hold on
loglog(Gamma_AB_10./G./h,F_AB_10./(2*pi*G*h*R),'s','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(Gamma_AB_1./G./h,F_AB_1./(2*pi*G*h*R),'s','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.8);hold on

%以下是补充的点
loglog(10^(-3.8)/(G*h),1.00312e-2/(2*pi*G*h*R),'s','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.8);hold on
loglog(10^(-3.7)/(G*h),1.28159e-2/(2*pi*G*h*R),'s','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(10^(-3.3)/(G*h),3.17888e-2/(2*pi*G*h*R),'^','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.8);hold on
loglog(10^(-3.2)/(G*h),4.09337e-2/(2*pi*G*h*R),'^','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
%loglog(10^(-2.8)/(G*h),9.83495e-2/(2*pi*G*h*R),'o','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor','blue',LineWidth=0.8);hold on
loglog(10^(-2.7)/(G*h),1.29262e-1/(2*pi*G*h*R),'o','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(10^(-2.35)/(G*h),2.8371e-1/(2*pi*G*h*R),'s','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(10^(-2.25)/(G*h),3.55152e-1/(2*pi*G*h*R),'^','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(10^(-2.15)/(G*h),4.57389e-1/(2*pi*G*h*R),'o','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on

loglog(10^(-4.8)/(G*h),1.0071e-3/(2*pi*G*h*R),'s','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.8);hold on
loglog(10^(-4.7)/(G*h),1.25341e-3/(2*pi*G*h*R),'s','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(10^(-4.3)/(G*h),3.16792e-3/(2*pi*G*h*R),'^','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.8);hold on
loglog(10^(-4.2)/(G*h),4.04686e-3/(2*pi*G*h*R),'^','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(10^(-3.8)/(G*h),1.00312e-2/(2*pi*G*h*R),'o','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.8);hold on
loglog(10^(-3.7)/(G*h),1.28214e-2/(2*pi*G*h*R),'o','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(10^(-3.35)/(G*h),2.85544e-2/(2*pi*G*h*R),'s','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(10^(-3.25)/(G*h),3.63627e-2/(2*pi*G*h*R),'^','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on
loglog(10^(-3.15)/(G*h),4.55344e-2/(2*pi*G*h*R),'o','MarkerSize',ms,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.8);hold on

x = logspace(-5,-0.5,1000);
y = x;
loglog(y,x,'-','Color','black',LineWidth=1);

%L = legend('N-H, $\sigma_0h/GZ_0=0.1$','N-H, $\sigma_0h/GZ_0=1.0$','M-R, $\sigma_0h/GZ_0=0.1$','M-R, $\sigma_0h/GZ_0=1.0$','A-B, $\sigma_0h/GZ_0=0.1$','A-B, $\sigma_0h/GZ_0=1.0$','Location','northwest','Interpreter','latex');
%L.ItemTokenSize = [20,8];
% L = legend('N-H','M-R','A-B','$\sigma_0h/GZ_0=0.1$','$\sigma_0h/GZ_0=1.0$','Location','northwest','Interpreter','latex');
L = legend('N-H','M-R','A-B','Location','northwest','Interpreter','latex');

L.Box = "off";

ylim([1e-5,0.14])
xlim([1e-5,0.14])
xticks([1e-5,1e-4,1e-3,1e-2,1e-1])
yticks([1e-5,1e-4,1e-3,1e-2,1e-1])

xlabel('$\Gamma/(Gh)$',Interpreter='latex')
ylabel('$F_\mathrm{pull-off}/(GRh)$',Interpreter='latex')

%exportgraphics(gcf, 'myPlot.png', 'BackgroundColor','none');