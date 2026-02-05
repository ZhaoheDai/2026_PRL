figure('Position', [100, 100,140,80])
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
ms = 4;

semilogx(Gamma_NH_10./G./h,delta_NH_10./h,'o','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
semilogx(Gamma_NH_1./G./h,delta_NH_1./h,'o','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.5);hold on
semilogx(Gamma_MR_10./G./h,delta_MR_10./h,'^','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
semilogx(Gamma_MR_1./G./h,delta_MR_1./h,'^','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.5);hold on
semilogx(Gamma_AB_10./G./h,delta_AB_10./h,'s','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
semilogx(Gamma_AB_1./G./h,delta_AB_1./h,'s','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.5);hold on

%以下是补充的点
loglog(10^(-3.8)/(G*h),-2e-4/h,'s','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.5);hold on
loglog(10^(-3.7)/(G*h),6e-4/h,'s','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
loglog(10^(-3.3)/(G*h),0/h,'^','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.5);hold on
loglog(10^(-3.2)/(G*h),2e-4/h,'^','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
%loglog(10^(-2.8)/(G*h),8.6e-3/h,'o','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.5);hold on
loglog(10^(-2.7)/(G*h),-4e-4/h,'o','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
loglog(10^(-2.35)/(G*h),-2e-4/h,'s','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
loglog(10^(-2.25)/(G*h),-8e-4/h,'^','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
loglog(10^(-2.15)/(G*h),0/h,'o','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on

loglog(10^(-4.8)/(G*h),0/h,'s','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.5);hold on
loglog(10^(-4.7)/(G*h),0/h,'s','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
loglog(10^(-4.3)/(G*h),0/h,'^','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.5);hold on
loglog(10^(-4.2)/(G*h),0/h,'^','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
loglog(10^(-3.8)/(G*h),-2e-4/h,'o','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c2,LineWidth=0.5);hold on
loglog(10^(-3.7)/(G*h),6e-4/h,'o','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
loglog(10^(-3.35)/(G*h),0/h,'s','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
loglog(10^(-3.25)/(G*h),2e-4/h,'^','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on
loglog(10^(-3.15)/(G*h),4e-4/h,'o','MarkerSize',4,'MarkerEdgeColor','black','MarkerFaceColor',c1,LineWidth=0.5);hold on


x = logspace(-5,-0.5,1000);
y = x.*0;
semilogx(x,y,'--','Color','black',LineWidth=1);

ylim([-0.2 0.2])
xlim([1e-5,10^(-0.5)])
xticks([1e-5,1e-3,1e-1])
%L = legend('FEM','Winkler','Hertz','Location','northwest');
%L.ItemTokenSize = [20,8];
%L.Box = "off";


xlabel('$\Gamma/(Gh)$',Interpreter='latex')
ylabel('$\delta_\mathrm{pull-off}/h$',Interpreter='latex')

%exportgraphics(gcf, 'myPlot.png', 'BackgroundColor','none');