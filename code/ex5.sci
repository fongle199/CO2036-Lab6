// Định nghĩa trục tần số omega từ -pi đến pi
w = linspace(-%pi, %pi, 1000);

// Tính H(e^{jw}), X(e^{jw}) và Y(e^{jw})
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));
Y = H .* X;

// Tính phổ biên độ và phổ pha của Y(e^{jw})
mag_Y = abs(Y);
phase_Y = atan(imag(Y), real(Y));

// Cấu hình mốc chia trục hoành theo bội số của pi
xticks_pos = [-%pi, -%pi/2, 0, %pi/2, %pi];
xticks_lbl = ["$-\pi$", "$-\frac{\pi}{2}$", "$0$", "$\frac{\pi}{2}$", "$\pi$"];

// ==========================================
// Vẽ Phổ biên độ |Y(e^{jw})|
// ==========================================
subplot(2, 1, 1);
plot(w, mag_Y, 'b', 'LineWidth', 2);
title("$\text{Amplitude Spectrum } |Y(e^{j\omega})|$", 'fontsize', 3);
xlabel("$\omega \text{ (rad/sample)}$", 'fontsize', 2);
ylabel("$|Y(e^{j\omega})|$", 'fontsize', 2);
ax1 = gca();
ax1.x_ticks = tlist(["ticks", "locations", "labels"], xticks_pos, xticks_lbl);
ax1.data_bounds = [-%pi, 0; %pi, 4.3];
xgrid();

// ==========================================
// Vẽ Phổ pha \angle Y(e^{jw})
// ==========================================
subplot(2, 1, 2);
plot(w, phase_Y, 'r', 'LineWidth', 2);
title("$\text{Phase Spectrum } \angle Y(e^{j\omega})$", 'fontsize', 3);
xlabel("$\omega \text{ (rad/sample)}$", 'fontsize', 2);
ylabel("$\angle Y(e^{j\omega}) \text{ (rad)}$", 'fontsize', 2);
ax2 = gca();
ax2.x_ticks = tlist(["ticks", "locations", "labels"], xticks_pos, xticks_lbl);
ax2.y_ticks = tlist(["ticks", "locations", "labels"], [-%pi, -%pi/2, 0, %pi/2, %pi], xticks_lbl);
ax2.data_bounds = [-%pi, -%pi-0.3; %pi, %pi+0.3];
xgrid();
