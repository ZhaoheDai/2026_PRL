figure('Position', [100, 100, 300, 180])
set(gco, 'FontSize', 10)

c = parula(20);
R = 10;
h = 0.1;
G = 1;
alpha = -linspace(0.001,0.9,1800);

nu = 0.3;
F_Winkler = (1-nu)/(1-2*nu).*alpha.^2 .*(2*pi);   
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

F_FEM_Neo_Hooke1 = [0.05395407975,0.1630958319,0.3330329061,0.5697613955,0.8750116229,1.262334824,1.734973669,2.301460505,2.986501455,3.792396307,4.76783371,5.932451248,7.358024597,9.134934425,11.40880585,14.46060276];
F_FEM_Neo_Hooke2 = [0.03937594965,0.1357803941,0.2920611203,0.5130165815,0.8044469953,1.172186852,1.618846416,2.166700125,2.816300631,3.591739655,4.513703823,5.614489555,6.956350327,8.592467308,10.65674591,13.3309269];
F_FEM_Neo_Hooke22 = [0.02754922397,0.1112129167,0.2561119795,0.4624798894,0.7399606109,1.090461254,1.524245024,2.049885988,2.677213192,3.424207687,4.315306664,5.377503395,6.664698601,8.235811234,10.20315552,12.73533821];
F_FEM_Neo_Hooke4 = [0.02662968636,0.1099873483,0.2564914525,0.4636122286,0.7398656607,1.09018147,1.524538279,2.046084404,2.678262472,3.422130108,4.31233263,5.378586292,6.659599304,8.22954464,10.19593048,12.72612572];

alpha_FEM= linspace(0.05,0.8,16);
alpha1 = -linspace(0.05,0.8,16);
F_Winkler1 = (1-nu)/(1-2*nu).*alpha1.^2 .*(2*pi);
f1=plot(-alpha,F_Neo_Hooke./R./h,'-',Color='black',LineWidth=1);hold on


R = 10;
h = 0.1;
plot(alpha_FEM+0.02,F_FEM_Neo_Hooke1./R./h,'o','MarkerSize',4,'Color','black',LineWidth=0.5);hold on
plot(alpha_FEM+0.01,F_FEM_Neo_Hooke2./R./h,'^','MarkerSize',4,'Color','black',LineWidth=0.5);hold on
plot(alpha_FEM,F_FEM_Neo_Hooke4./R./h,'s','MarkerSize',4,'Color','black',LineWidth=0.5);hold on

L = legend('Theory','$R_1/R_2=1$','$R_1/R_2=2$','$R_1/R_2=4$','Location','northwest','Interpreter','latex');
L.ItemTokenSize = [20,8];
L.Box = "off";

xlim([0,0.82])
ylim([-0.1,15])

xlabel('$\delta/h$',Interpreter='latex')
ylabel('$F/(G\bar{R}h)$',Interpreter='latex')

