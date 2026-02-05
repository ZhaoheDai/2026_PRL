close all;


load("S2_S3_data.mat");
plot_S2(results_set);
plot_S3(results_set);

function plot_S2(results_set)

    figure('Position', [100, 100, 400, 300])
    co = parula(8);
    
    G = 1;
    v_values = [0.3,0.45,0.49,0.499];

    h = 0.1;

    for i = 1:4
        v = v_values(i);
        K = 2*G*(1+v)/(3*(1-2*v));
        G_ND = K;
        for j = 1:3
            R = 10^(j-1);
            results = results_set{i,j};
            plot(results.dh_values, results.F0_values/G_ND, LineStyle="--", LineWidth= 1, Color=co(i*2-1,:)); hold on;
            
            data_file_name = sprintf("neohookean%d.xlsx",R/h);
            FEM_data = readmatrix(data_file_name);
            for k = 1:11
                dh_FEM(k) = -FEM_data(k*10-9,1)/h;
                F_FEM(k) = -FEM_data(k*10-9,i+1);
            end
            switch j
                case 1
                    plot(dh_FEM,F_FEM/(2*pi*R*h*G_ND),'o','MarkerSize',5,'MarkerFaceColor',co(i*2-1,:),'MarkerEdgeColor','black',LineWidth=0.5);hold on;
                case 2
                    plot(dh_FEM,F_FEM/(2*pi*R*h*G_ND),'^','MarkerSize',5,'MarkerFaceColor',co(i*2-1,:),'MarkerEdgeColor','black',LineWidth=0.5);hold on;
                case 3
                    plot(dh_FEM,F_FEM/(2*pi*R*h*G_ND),'s','MarkerSize',5,'MarkerFaceColor',co(i*2-1,:),'MarkerEdgeColor','black',LineWidth=0.5);hold on;

            end
        end
        
    end

    xlabel('$\delta/h$',Interpreter = 'latex')
    ylabel('$F/(2\pi KRh)$',Interpreter = 'latex')
    grid off;
    
end

function plot_S3(results_set)


    figure('Position', [100, 100, 400, 300])

    co = parula(8);
    
    G = 1;
    v_values = [0.3,0.45,0.49,0.499];

    h = 0.1;
    R = 10;
     

    for i = 1:4
        v = v_values(i);
        K = 2*G*(1+v)/(3*(1-2*v));
        G_ND = K;
            
            results = results_set{i,2};
            plot(results.dh_values, results.F3_values/G_ND, LineStyle="-", LineWidth= 1, Color=co(i*2-1,:)); hold on;
            plot(results.dh_values, results.F0_values/G_ND, LineStyle="--", LineWidth= 1, Color=co(i*2-1,:)); hold on;
            data_file_name = sprintf("neohookean%d.xlsx",R/h);
            FEM_data = readmatrix(data_file_name);
            for k = 1:11
                dh_FEM(k) = -FEM_data(k*10-9,1)/h;
                F_FEM(k) = -FEM_data(k*10-9,i+1);
            end

          plot(dh_FEM,F_FEM/(2*pi*R*h*G_ND),'^','MarkerSize',6,'MarkerFaceColor',co(2*i-1,:),'MarkerEdgeColor','black',LineWidth=0.5);hold on;
    end

    xlabel('$\delta/h$',Interpreter = 'latex')
    ylabel('$F/(2\pi KRh)$',Interpreter = 'latex')
    grid off;

end