clear; clc; clf;

w = linspace(-%pi, %pi, 2000);
n_a = 0:5;
x_a = ones(1, 6);

X_a = zeros(w);
for idx = 1:length(w)
    X_a(idx) = sum(x_a .* exp(-%i * w(idx) * n_a));
end
X_a = clean(X_a, 1e-12);

mag_a = abs(X_a);
phase_a = atan(imag(X_a), real(X_a));

subplot(2, 1, 1);
plot(w, mag_a, 'b', 'LineWidth', 2);
xgrid();
set(gca(), "data_bounds", [-%pi, -0.5; %pi, 6.5]);
title("$\text{Cau (a): Pho bien do } |X(e^{j\omega})|$", "fontsize", 3);
xlabel("$\omega \text{ (rad/mau)}$", "fontsize", 2);
ylabel("$|X(e^{j\omega})|$", "fontsize", 2);

subplot(2, 1, 2);
plot(w, phase_a, 'r', 'LineWidth', 2);
xgrid();
set(gca(), "data_bounds", [-%pi, -4; %pi, 4]);
title("$\text{Cau (a): Pho pha } \angle X(e^{j\omega})$", "fontsize", 3);
xlabel("$\omega \text{ (rad/mau)}$", "fontsize", 2);
ylabel("$\text{Pha (rad)}$", "fontsize", 2);
