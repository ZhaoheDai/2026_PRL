figure('Position', [100, 100, 120, 150])
nu = 0.3;
alpha = linspace(-0.5,0.5,100);
F_Winkler = 2*(1-nu)/(1-2*nu).*alpha;
F_Our_Theory = 2.*(2+alpha).*alpha./3./(1+alpha).^(5/3)+2*(1+nu)/3/(1-2*nu).*alpha;
plot(-alpha,-F_Our_Theory./(2*(1-nu)/(1-2*nu)),'-',Color='black',LineWidth=1);hold on
plot(-alpha,-F_Winkler./(2*(1-nu)/(1-2*nu)),'--',Color='black',LineWidth=1);hold on

alpha = linspace(-0.5,0.5,10);
F_Our_Theory = -2/3.*(1+alpha).^(-5/3)+ 2/3.*(1+alpha./3)+2*(1+nu)/3/(1-2*nu).*alpha;
plot(-alpha,-F_Our_Theory./(2*(1-nu)/(1-2*nu)),'o',Color='black',LineWidth=1,MarkerSize=3);hold on


xlabel('w')
ylabel('p')

box off
hAxes = findobj(gcf,"Type","axes");
hAxes.YTick = [];
hAxes.XTick = [];
hAxes.XAxisLocation = 'origin';
hAxes.YAxisLocation = 'origin';

