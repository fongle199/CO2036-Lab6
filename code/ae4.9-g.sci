clear; clc; clf;

w = linspace(-%pi, %pi, 2000);
n_g = -2:2;
x_g = [-2, -1, 0, 1, 2];

X_g = zeros(w);
for idx = 1:length(w)
    X_g(idx) = sum(x_g .* exp(-%i * w(idx) * n_g));
end
X_g = clean(X_g, 1e-12);

mag_g = abs(X_g);
phase_g = atan(imag(X_g), real(X_g));

subplot(2, 1, 1);
plot(w, mag_g, 'b', 'LineWidth', 2);
xgrid();
set(gca(), "data_bounds", [-%pi, -0.3; %pi, 4]);
title("$\text{Cau (g): Pho bien do } |X(e^{j\omega})|$", "fontsize", 3);
xlabel("$\omega \text{ (rad/mau)}$", "fontsize", 2);
ylabel("$|X(e^{j\omega})|$", "fontsize", 2);

subplot(2, 1, 2);
plot(w, phase_g, 'r', 'LineWidth', 2);
xgrid();
set(gca(), "data_bounds", [-%pi, -2.2; %pi, 2.2]);
title("$\text{Cau (g): Pho pha } \angle X(e^{j\omega})$", "fontsize", 3);
xlabel("$\omega \text{ (rad/mau)}$", "fontsize", 2);
ylabel("$\text{Pha (rad)}$", "fontsize", 2);
