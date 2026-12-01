clear; clc; clf;

w = linspace(-%pi, %pi, 2000);
n_f = -4:4;
x_f = 2 - 0.5 * n_f;

X_f = zeros(w);
for idx = 1:length(w)
    X_f(idx) = sum(x_f .* exp(-%i * w(idx) * n_f));
end
X_f = clean(X_f, 1e-12);

mag_f = abs(X_f);
phase_f = atan(imag(X_f), real(X_f));

subplot(2, 1, 1);
plot(w, mag_f, 'b', 'LineWidth', 2);
xgrid();
set(gca(), "data_bounds", [-%pi, -1; %pi, 19]);
title("$\text{Cau (f): Pho bien do } |X(e^{j\omega})|$", "fontsize", 3);
xlabel("$\omega \text{ (rad/mau)}$", "fontsize", 2);
ylabel("$|X(e^{j\omega})|$", "fontsize", 2);

subplot(2, 1, 2);
plot(w, phase_f, 'r', 'LineWidth', 2);
xgrid();
set(gca(), "data_bounds", [-%pi, -4; %pi, 4]);
title("$\text{Cau (f): Pho pha } \angle X(e^{j\omega})$", "fontsize", 3);
xlabel("$\omega \text{ (rad/mau)}$", "fontsize", 2);
ylabel("$\text{Pha (rad)}$", "fontsize", 2);
