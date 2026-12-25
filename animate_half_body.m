% Animation: uniform flow + source (Rankine half body) with tracer particles
clear; clc; close all;

U = 1; m = 5; dt = 0.03; N = 150; L = 3;

[X, Y] = meshgrid(linspace(-L, L, 400));
psi = U*Y + (m/(2*pi))*atan2(Y, X);

figure('Color', 'k'); hold on;
contour(X, Y, psi, 40, 'r');
axis equal; axis([-L L -L L]);
set(gca, 'Color', 'k', 'XColor', 'w', 'YColor', 'w');
title('Uniform + Source Flow', 'Color', 'w');

xp = -L + 2*L*rand(1, N);
yp = -L + 2*L*rand(1, N);
h = plot(xp, yp, 'go', 'MarkerFaceColor', 'g', 'MarkerSize', 4);

for k = 1:200
    r2 = max(xp.^2 + yp.^2, 0.01);
    xp = xp + (U + m*xp./(2*pi*r2))*dt;
    yp = yp + (m*yp./(2*pi*r2))*dt;

    % re-inject particles at the inlet
    out = abs(xp) > L | abs(yp) > L;
    xp(out) = -L;
    yp(out) = -L + 2*L*rand(1, nnz(out));

    set(h, 'XData', xp, 'YData', yp);
    drawnow;

    if mod(k, 3) == 0
        [A, map] = rgb2ind(frame2im(getframe(gcf)), 64);
        if k == 3
            imwrite(A, map, 'half_body.gif', 'gif', 'LoopCount', Inf, 'DelayTime', 0.08);
        else
            imwrite(A, map, 'half_body.gif', 'gif', 'WriteMode', 'append', 'DelayTime', 0.08);
        end
    end
end
