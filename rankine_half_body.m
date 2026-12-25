% Rankine half body: uniform flow + line source (2D potential flow)
clear; clc; close all;

U = 5;      % uniform flow velocity (m/s)
m = 10;     % source strength (m^2/s)

xs = -m/(2*pi*U);       % stagnation point
h_inf = m/(2*U);        % half width far downstream
h_0 = m/(4*U);          % half width at x = 0
fprintf('Stagnation point x     = %.4f m\n', xs);
fprintf('Half width at x = 0    = %.4f m\n', h_0);
fprintf('Asymptotic half width  = %.4f m\n', h_inf);

% Stream function on the upper half plane (mirrored for the lower half,
% which avoids the atan2 branch cut)
[X, Y] = meshgrid(linspace(-2, 4, 600), linspace(0, 2.5, 300));
psi = U*Y + (m/(2*pi))*atan2(Y, X);

% Body surface: dividing streamline psi = m/2
th = linspace(0.12, pi - 1e-4, 500);
r = m*(pi - th) ./ (2*pi*U*sin(th));
xb = r.*cos(th);
yb = r.*sin(th);

% Figure 1: streamlines
figure; hold on;
levels = linspace(0.5, 14, 28);
contour(X, Y, psi, levels, 'b');
contour(X, -Y, psi, levels, 'b');
plot(xb, yb, 'k', xb, -yb, 'k', 'LineWidth', 2);
plot(xs, 0, 'ro', 'MarkerFaceColor', 'r');
plot(0, 0, 'k*');
axis equal; axis([-2 4 -2.5 2.5]);
xlabel('x (m)'); ylabel('y (m)');
title('Streamlines around a Rankine half body');
print('-dpng', '-r150', 'streamlines.png');

% Figure 2: pressure coefficient on the body surface
V2 = (U + m*cos(th)./(2*pi*r)).^2 + (m*sin(th)./(2*pi*r)).^2;
Cp = 1 - V2/U^2;
figure;
plot(xb, Cp, 'LineWidth', 1.5); grid on;
xlim([xs 4]);
xlabel('x (m)'); ylabel('C_p');
title('Surface pressure coefficient');
print('-dpng', '-r150', 'pressure_coefficient.png');
