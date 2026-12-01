// Định nghĩa trục tần số omega từ -pi đến pi (1000 điểm)
w = linspace(-%pi, %pi, 1000);

// ==========================================
// 1. Tín hiệu x1(n) = 0.1^n * u(n)
// ==========================================
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
mag_X1 = abs(X1);
phase_X1 = atan(imag(X1), real(X1));

// ==========================================
// 2. Tín hiệu x2(n) = d(n) + d(n-1) + d(n-2) + d(n-3)
// ==========================================
n2 = 0:3;
x2 = [1, 1, 1, 1];
X2 = x2 * exp(-%i * n2' * w);
mag_X2 = abs(X2);
phase_X2 = atan(imag(X2), real(X2));

// Cấu hình mốc chia trục hoành chuẩn theo đơn vị pi
xticks_pos = [-%pi, -%pi/2, 0, %pi/2, %pi];
xticks_lbl = ["$-\pi$", "$-\frac{\pi}{2}$", "$0$", "$\frac{\pi}{2}$", "$\pi$"];

// ==========================================
// 3. Vẽ đồ thị với nhãn LaTeX chuẩn xác
// ==========================================
// Đồ thị 1: Phổ biên độ của x1(n)
subplot(2, 2, 1);
plot(w, mag_X1, 'b', 'LineWidth', 2);
title("$\text{Amplitude Spectrum } |X_1(e^{j\omega})|$", 'fontsize', 3);
xlabel("$\omega \text{ (rad/sample)}$", 'fontsize', 2);
ylabel("$|X_1(e^{j\omega})|$", 'fontsize', 2);
ax1 = gca();
ax1.x_ticks = tlist(["ticks", "locations", "labels"], xticks_pos, xticks_lbl);
ax1.data_bounds = [-%pi, 0.85; %pi, 1.15];
xgrid();

// Đồ thị 2: Phổ pha của x1(n)
subplot(2, 2, 2);
plot(w, phase_X1, 'r', 'LineWidth', 2);
title("$\text{Phase Spectrum } \angle X_1(e^{j\omega})$", 'fontsize', 3);
xlabel("$\omega \text{ (rad/sample)}$", 'fontsize', 2);
ylabel("$\angle X_1(e^{j\omega}) \text{ (rad)}$", 'fontsize', 2);
ax2 = gca();
ax2.x_ticks = tlist(["ticks", "locations", "labels"], xticks_pos, xticks_lbl);
ax2.data_bounds = [-%pi, -0.15; %pi, 0.15];
xgrid();

// Đồ thị 3: Phổ biên độ của x2(n)
subplot(2, 2, 3);
plot(w, mag_X2, 'b', 'LineWidth', 2);
title("$\text{Amplitude Spectrum } |X_2(e^{j\omega})|$", 'fontsize', 3);
xlabel("$\omega \text{ (rad/sample)}$", 'fontsize', 2);
ylabel("$|X_2(e^{j\omega})|$", 'fontsize', 2);
ax3 = gca();
ax3.x_ticks = tlist(["ticks", "locations", "labels"], xticks_pos, xticks_lbl);
ax3.data_bounds = [-%pi, 0; %pi, 4.2];
xgrid();

// Đồ thị 4: Phổ pha của x2(n)
subplot(2, 2, 4);
plot(w, phase_X2, 'r', 'LineWidth', 2);
title("$\text{Phase Spectrum } \angle X_2(e^{j\omega})$", 'fontsize', 3);
xlabel("$\omega \text{ (rad/sample)}$", 'fontsize', 2);
ylabel("$\angle X_2(e^{j\omega}) \text{ (rad)}$", 'fontsize', 2);
ax4 = gca();
ax4.x_ticks = tlist(["ticks", "locations", "labels"], xticks_pos, xticks_lbl);
ax4.y_ticks = tlist(["ticks", "locations", "labels"], [-%pi, -%pi/2, 0, %pi/2, %pi], xticks_lbl);
ax4.data_bounds = [-%pi, -%pi-0.3; %pi, %pi+0.3];
xgrid();
