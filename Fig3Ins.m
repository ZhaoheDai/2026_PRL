figure('Position', [100, 100, 400, 240])
set(gco, 'FontSize', 10)

c = parula(20);
%R = 10;
h = 0.1;
G = 1;
alpha = -linspace(0.05,0.9,1800);
data = readmatrix('re_plot_data_3.xlsx');


nu = 0.3;
F_Winkler = -(1-nu)/(1-2*nu).*alpha.^2 .*(2*pi);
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

alpha_FEM = -data(2:end,1)./h;
F_FEM_Neo_Hooke10 = -data(2:end,2);
F_FEM_Neo_Hooke100 = -data(2:end,3);
F_FEM_Neo_Hooke1000 = -data(2:end,4);
F_FEM_Mooney_Rivlin10 = -data(2:end,5);
F_FEM_Mooney_Rivlin100 = -data(2:end,6);
F_FEM_Mooney_Rivlin1000 = -data(2:end,7);
F_FEM_Arruda_Boyce10 = -data(2:end,8);
F_FEM_Arruda_Boyce100 = -data(2:end,9);
F_FEM_Arruda_Boyce1000 = -data(2:end,10);

f1=plot(-alpha,F_Neo_Hooke,'-',Color='black',LineWidth=1.5);hold on
f2=plot(-alpha,F_Mooney_Rivlin,'--',Color='black',LineWidth=1.5);hold on
f3=plot(-alpha,F_Arruda_Boyce,':',Color='black',LineWidth=1.5);hold on

R = 1;
h = 0.1;
for i = 1:18
    plot(alpha_FEM(i),F_FEM_Neo_Hooke10(i)/(G*R*h),'o','MarkerSize',6,'Color',c(i,:),LineWidth=1.5);hold on
    plot(alpha_FEM(i),F_FEM_Mooney_Rivlin10(i)/(G*R*h),'^','MarkerSize',6,'Color',c(i,:),LineWidth=1.5);hold on
    plot(alpha_FEM(i),F_FEM_Arruda_Boyce10(i)/(G*R*h),'s','MarkerSize',6,'Color',c(i,:),LineWidth=1.5);hold on
end

R = 100;
h = 0.1;
for i = 1:18
    plot(alpha_FEM(i),F_FEM_Neo_Hooke1000(i)/(G*R*h),'o','MarkerSize',6,'MarkerFaceColor',c(i,:),'MarkerEdgeColor',c(i,:),LineWidth=1);hold on
    plot(alpha_FEM(i),F_FEM_Mooney_Rivlin1000(i)/(G*R*h),'^','MarkerSize',6,'MarkerFaceColor',c(i,:),'MarkerEdgeColor',c(i,:),LineWidth=1);hold on
    plot(alpha_FEM(i),F_FEM_Arruda_Boyce1000(i)/(G*R*h),'s','MarkerSize',6,'MarkerFaceColor',c(i,:),'MarkerEdgeColor',c(i,:),LineWidth=1);hold on
end
R = 10;
h = 0.1;
for i = 1:18
    plot(alpha_FEM(i),F_FEM_Neo_Hooke100(i)/(G*R*h),'o','MarkerSize',6,'MarkerFaceColor',c(i,:),'MarkerEdgeColor','black',LineWidth=1);hold on
    plot(alpha_FEM(i),F_FEM_Mooney_Rivlin100(i)/(G*R*h),'^','MarkerSize',6,'MarkerFaceColor',c(i,:),'MarkerEdgeColor','black',LineWidth=1);hold on
    plot(alpha_FEM(i),F_FEM_Arruda_Boyce100(i)/(G*R*h),'s','MarkerSize',6,'MarkerFaceColor',c(i,:),'MarkerEdgeColor','black',LineWidth=1);hold on
end


L = legend('N-H','M-R','A-B','Location','northwest','Interpreter','latex');
L.ItemTokenSize = [20,8];
L.Box = "off";

xlim([0,0.9])
ylim([0,25])
xticks([0,0.2,0.4,0.6,0.8])
xlabel('$\delta/h$',Interpreter='latex')
ylabel('$F/(GRh)$',Interpreter='latex')
cb=colorbar;
cb.Label.String = 'Stress (MPa)'; 
cb.Label.Rotation = 0;             
ylabel(cb,'$\delta/h$',Interpreter = 'latex')
cb.Label.VerticalAlignment = 'top';
cb.Label.Position = [cb.Label.Position(1)-1.7, cb.Label.Position(2)-0.52, cb.Label.Position(3)];
