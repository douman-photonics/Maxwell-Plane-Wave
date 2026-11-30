
%% Maxwell's Equations: Electromagnetic Plane Wave
% Propagation of a plane electromagnetic wave in free space
%
% Electric field: y-direction
% Magnetic field: z-direction
% Propagation:    +x-direction

clear;
clc;
close all;

%% 1. Physical Constants

c0 = 299792458;
mu0 = 4*pi*1e-7;
eps0 = 1/(mu0*c0^2);

eta0 = sqrt(mu0/eps0);

%% 2. Wave Parameters

lambda0 = 1e-6;          % Wavelength (m)
f0 = c0/lambda0;         % Frequency (Hz)

omega = 2*pi*f0;
k = 2*pi/lambda0;

E0 = 1;                  % Electric field amplitude (V/m)
H0 = E0/eta0;            % Magnetic field amplitude (A/m)

%% 3. Spatial and Temporal Grids

x = linspace(0,5*lambda0,500);

t = 0;

[X,T] = meshgrid(x,t);

%% 4. Electromagnetic Fields

E = E0*cos(k*X-omega*T);
H = H0*cos(k*X-omega*T);

%% 5. Display Physical Parameters

fprintf('\nMAXWELL PLANE WAVE SIMULATION\n');
fprintf('----------------------------------\n');

fprintf('Wavelength          : %.2f um\n',lambda0*1e6);
fprintf('Frequency           : %.3f THz\n',f0/1e12);
fprintf('Wave number         : %.3e rad/m\n',k);
fprintf('Angular frequency   : %.3e rad/s\n',omega);

fprintf('Electric amplitude  : %.3f V/m\n',E0);
fprintf('Magnetic amplitude  : %.6e A/m\n',H0);

fprintf('Wave impedance      : %.3f Ohm\n',eta0);
fprintf('Wave velocity       : %.3e m/s\n',c0);

%% 6. Electric and Magnetic Fields

figure('Color','w','Position',[100 100 950 600]);

subplot(2,1,1);

plot(x*1e6,E(1,:), ...
    'LineWidth',2);

xlabel('Position (\mum)');
ylabel('E_y (V/m)');

title('Electric Field');

grid on;
box on;

set(gca,'FontName','Arial', ...
    'FontSize',11,'LineWidth',1.1);

subplot(2,1,2);

plot(x*1e6,H(1,:), ...
    'LineWidth',2);

xlabel('Position (\mum)');
ylabel('H_z (A/m)');

title('Magnetic Field');

grid on;
box on;

set(gca,'FontName','Arial', ...
    'FontSize',11,'LineWidth',1.1);

%% 7. Electromagnetic Field Relationship

figure('Color','w','Position',[150 150 900 450]);

plot(x*1e6,E(1,:)/E0, ...
    'LineWidth',2);

hold on;

plot(x*1e6,H(1,:)/H0,'--', ...
    'LineWidth',2);

xlabel('Position (\mum)');
ylabel('Normalized Amplitude');

title('Electric and Magnetic Field Comparison');

legend('E_y / E_0','H_z / H_0', ...
    'Location','best');

grid on;
box on;

set(gca,'FontName','Arial', ...
    'FontSize',11,'LineWidth',1.1);

%% 8. Save Results

outputFolder = 'Results';

if ~exist(outputFolder,'dir')
    mkdir(outputFolder);
end

exportgraphics(figure(1), ...
    fullfile(outputFolder,'01_Electromagnetic_Fields.png'), ...
    'Resolution',300);

exportgraphics(figure(2), ...
    fullfile(outputFolder,'02_Field_Comparison.png'), ...
    'Resolution',300);

fprintf('\nSimulation completed successfully.\n');



%% 9. Electromagnetic Wave Animation and GIF Export

outputFolder = 'C:\Users\Admin\Desktop\GitHub\Home Works\New folder\Results';

if ~exist(outputFolder,'dir')
    mkdir(outputFolder);
end

gifFile = fullfile(outputFolder,'Maxwell_Wave_Animation.gif');

fig = figure('Color','w','Position',[150 100 1050 700]);

x_um = x*1e6;
lambda_um = lambda0*1e6;

numberOfFrames = 120;
timePeriod = 1/f0;
delayTime = 0.04;

for frame = 1:numberOfFrames

    currentTime = (frame-1)*timePeriod/numberOfFrames;

    % Electromagnetic fields
    Ey = E0*cos(k*x-omega*currentTime);
    Hz = H0*cos(k*x-omega*currentTime);

    clf(fig);

    %% Electric Field

    subplot(2,1,1);

    plot(x_um,Ey,'b','LineWidth',2);
    hold on;

    % Continuous wavelength marker
    x1 = c0*currentTime*1e6 + lambda_um;
    x2 = x1 + lambda_um;

    y_arrow = 1.12;

    plot([x1 x2],[y_arrow y_arrow],'k','LineWidth',1.5);

    plot([x1 x1],[1.05 1.19],'k','LineWidth',1.5);
    plot([x2 x2],[1.05 1.19],'k','LineWidth',1.5);

    % Arrowheads
    plot([x1 x1+0.07],[1.12 1.17],'k');
    plot([x1 x1+0.07],[1.12 1.07],'k');

    plot([x2 x2-0.07],[1.12 1.17],'k');
    plot([x2 x2-0.07],[1.12 1.07],'k');

    text((x1+x2)/2,1.22, ...
        sprintf('\\lambda = %.2f \\mum',lambda_um), ...
        'HorizontalAlignment','center', ...
        'FontSize',11,'FontWeight','bold');

    xlabel('Position (\mum)');
    ylabel('E_y (V/m)');
    title('Electric Field Propagation');

    xlim([0 5]);
    ylim([-1.3 1.4]);

    grid on;
    box on;

    set(gca,'FontName','Arial', ...
        'FontSize',11,'LineWidth',1.1);

    %% Magnetic Field

    subplot(2,1,2);

    plot(x_um,Hz/H0, ...
        'Color',[0.00 0.55 0.55], ...
        'LineWidth',2);

    xlabel('Position (\mum)');
    ylabel('H_z / H_0');

    title('Magnetic Field Propagation');

    xlim([0 5]);
    ylim([-1.2 1.2]);

    grid on;
    box on;

    set(gca,'FontName','Arial', ...
        'FontSize',11,'LineWidth',1.1);

    %% Animation Title

    sgtitle(sprintf( ...
        'Electromagnetic Wave Propagation | t = %.2f fs', ...
        currentTime*1e15));

    drawnow;

    %% Capture and Save GIF Frame

    capturedFrame = getframe(fig);
    [imind,cm] = rgb2ind(frame2im(capturedFrame),256);

    if frame == 1

        imwrite(imind,cm,gifFile,'gif', ...
            'LoopCount',Inf, ...
            'DelayTime',delayTime);

    else

        imwrite(imind,cm,gifFile,'gif', ...
            'WriteMode','append', ...
            'DelayTime',delayTime);

    end

end

fprintf('\nGIF successfully saved:\n%s\n',gifFile);
