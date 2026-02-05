figure('Position', [100, 100, 200, 150])

set(gco, 'FontSize', 10)
cmap = parula(256);
%R = 10;
h = 0.1;
G = 1;

data = readmatrix('re_plot_data_3.xlsx');
alpha = data(2:end,1)./h;

nu = 0.3;
F_Winkler = -(1-nu)/(1-2*nu).*alpha.^2 .*(2*pi);   
F_Neo_Hooke = -(3/2-3./(2.*(1+alpha).^(2/3))-(2+alpha).*alpha./2./(1+alpha).^(2/3)-(1+nu)/3/(1-2*nu).*alpha.^2) .*(2*pi);
F_Mooney_Rivlin =(((3+2.*alpha+alpha.^2)./(1+alpha).^(2/3)-3)./4 + ((3+4.*alpha+2.*alpha.^2)./(1+alpha).^(4/3)-3)./4+(1+nu)/3/(1-2*nu).*alpha.^2) .*(2*pi);
lambdam = 2.5;
ci = [1/2,1/20,11/1050,19/7000,519/673750];
k = 1+3/5/lambdam^2+99/175/lambdam^4+513/875/lambdam^6+42039/67375/lambdam^8;
F_Arruda_Boyce = zeros(1,30);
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

val = alpha_FEM;    
idx = 1 + val * (size(cmap,1) - 1);

R = 1;
h = 0.1;
for i = 1:20
    col = interp1(1:size(cmap,1), cmap, idx);
    loglog(F_Neo_Hooke(i),F_FEM_Neo_Hooke10(i)/(G*R*h),'o','MarkerSize',4,'Color',col(i,:),LineWidth=1.5);hold on
    plot(F_Mooney_Rivlin(i),F_FEM_Mooney_Rivlin10(i)/(G*R*h),'^','MarkerSize',4,'Color',col(i,:),LineWidth=1.5);hold on
    plot(F_Arruda_Boyce(i),F_FEM_Arruda_Boyce10(i)/(G*R*h),'s','MarkerSize',4,'Color',col(i,:),LineWidth=1.5);hold on
end

R = 100;
h = 0.1;
for i = 1:20
    col = interp1(1:size(cmap,1), cmap, idx);
    plot(F_Neo_Hooke(i),F_FEM_Neo_Hooke1000(i)/(G*R*h),'o','MarkerSize',4,'MarkerFaceColor',col(i,:),'MarkerEdgeColor',col(i,:),LineWidth=0.5);hold on
    plot(F_Mooney_Rivlin(i),F_FEM_Mooney_Rivlin1000(i)/(G*R*h),'^','MarkerSize',4,'MarkerFaceColor',col(i,:),'MarkerEdgeColor',col(i,:),LineWidth=0.5);hold on
    plot(F_Arruda_Boyce(i),F_FEM_Arruda_Boyce1000(i)/(G*R*h),'s','MarkerSize',4,'MarkerFaceColor',col(i,:),'MarkerEdgeColor',col(i,:),LineWidth=0.5);hold on
end
R = 10;
h = 0.1;
for i = 1:20
    col = interp1(1:size(cmap,1), cmap, idx);
    plot(F_Neo_Hooke(i),F_FEM_Neo_Hooke100(i)/(G*R*h),'o','MarkerSize',4,'MarkerFaceColor',col(i,:),'MarkerEdgeColor','black',LineWidth=0.5);hold on
    plot(F_Mooney_Rivlin(i),F_FEM_Mooney_Rivlin100(i)/(G*R*h),'^','MarkerSize',4,'MarkerFaceColor',col(i,:),'MarkerEdgeColor','black',LineWidth=0.5);hold on
    plot(F_Arruda_Boyce(i),F_FEM_Arruda_Boyce100(i)/(G*R*h),'s','MarkerSize',4,'MarkerFaceColor',col(i,:),'MarkerEdgeColor','black',LineWidth=0.5);hold on
end
x =linspace(0,50,1000);
plot(x,x,'--',LineWidth=1,Color='black');hold on

xlim([0.1,40])
ylim([0.1,40])
xticks([0.1 1 10]);
yticks([0.1 1 10]);
xlabel('$F_{\mathrm{theory}}/(GRh)$',Interpreter = 'latex')
ylabel('$F_\mathrm{FEM}/(GRh)$',Interpreter = 'latex')
