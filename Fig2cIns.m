% figure('Position', [100, 100, 220, 140])
figure('Position', [100, 100, 370, 230])

set(gco, 'FontSize', 10)
%set(gcf,'Color','none');
%set(gca,'Color','none');

c = parula(20);
%R = 10;
h = 0.1;
G = 1;
alpha = -linspace(0.001,0.9,1800);

nu = 0.3;
F_Winkler = (1-nu)/(1-2*nu).*alpha.^2 .*(2*pi);   %ND
F_Neo_Hooke = -(3/2-3./(2.*(1+alpha).^(2/3))-(2+alpha).*alpha./2./(1+alpha).^(2/3)-(1+nu)/3/(1-2*nu).*alpha.^2) .*(2*pi);
F_Mooney_Rivlin =(((3+2.*alpha+alpha.^2)./(1+alpha).^(2/3)-3)./4 + ((3+4.*alpha+2.*alpha.^2)./(1+alpha).^(4/3)-3)./4+(1+nu)/3/(1-2*nu).*alpha.^2) .*(2*pi);
ci = [1/2,1/20,11/1050,19/7000,519/673750];
lambdam = 2.5;
k = 1+3/5/lambdam^2+99/175/lambdam^4+513/875/lambdam^6+42039/67375/lambdam^8;
F_Arruda_Boyce = zeros(1,1800);
for i = 1:5
    F_Arruda_Boyce = F_Arruda_Boyce + ci(i)/lambdam^(2*i-2).*(((3+2.*alpha+alpha.^2)./(1+alpha).^(2/3)).^i-3^i)./k;
end
F_Arruda_Boyce = (F_Arruda_Boyce + (1+nu)/3/(1-2*nu).*(alpha+alpha.^2./2-log(1+alpha))).*(2*pi);

data = readmatrix('re_plot_data.xlsx');

F_FEM_Neo_Hooke100 = -data(2:end,3);
F_FEM_Neo_Hooke10 = -data(2:end,5);
F_FEM_Neo_Hooke1000 = -data(2:end,7);
alpha_FEM = -data(2:end,1)./h;

alpha1 = -linspace(0.09,0.9,20);
F_Winkler1 = (1-nu)/(1-2*nu).*alpha1.^2 .*(2*pi);
f1=plot(-alpha,F_Neo_Hooke,'-',Color='black',LineWidth=1);hold on
f2=plot(-alpha,F_Winkler,'--',Color='black',LineWidth=1);

R = 1;
h = 0.1;
plot(alpha_FEM,F_FEM_Neo_Hooke10./R./h,'o','MarkerSize',6,'Color','black',LineWidth=0.5);hold on

R = 10;
h = 0.1;
plot(alpha_FEM,F_FEM_Neo_Hooke100./R./h,'^','MarkerSize',6,'Color','black',LineWidth=0.5);hold on

R = 100;
h = 0.1;
plot(alpha_FEM,F_FEM_Neo_Hooke1000./R./h,'s','MarkerSize',6,'Color','black',LineWidth=0.5);hold on

% L = legend('Our theory','Winkler','$R/h=10^1$','$R/h=10^2$','$R/h=10^3$','Location','northwest','Interpreter','latex');
% L.ItemTokenSize = [20,8];
% L.Box = "off";

xlim([0,0.9])
ylim([-1,26])

xlabel('$\delta/h$',Interpreter='latex')
ylabel('$F/(GRh)$',Interpreter='latex')
gca.YAxisLocation = 'right';

ax = gca;                     
ax.YAxisLocation = 'right'; 