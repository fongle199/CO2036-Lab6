// Chuẩn hóa tham số tau = 1 (trục tần số tính theo đơn vị 1/tau)
tau = 1;
F = linspace(-4/tau, 4/tau, 2000);

// Tính phổ Xa(F) = tau * (sin(pi * F * tau) / (pi * F * tau))^2
u = %pi * F * tau;
mag_Xa = zeros(F);
idx_nonzero = find(abs(u) > %eps);
mag_Xa(idx_nonzero) = tau * (sin(u(idx_nonzero)) ./ u(idx_nonzero)).^2;
mag_Xa(abs(u) <= %eps) = tau; // Giới hạn tại F = 0: Xa(0) = tau

// Phổ pha: bằng 0 tại các điểm có biên độ dương
phase_Xa = zeros(F);

// Cấu hình mốc chia trục tần số theo bội số của 1/tau
fticks_pos = [-4/tau, -3/tau, -2/tau, -1/tau, 0, 1/tau, 2/tau, 3/tau, 4/tau];
fticks_lbl = ["$-\frac{4}{\tau}$", "$-\frac{3}{\tau}$", "$-\frac{2}{\tau}$", "$-\frac{1}{\tau}$", "$0$", "$\frac{1}{\tau}$", "$\frac{2}{\tau}$", "$\frac{3}{\tau}$", "$\frac{4}{\tau}$"];

// ==========================================
// 1. Phổ biên độ |Xa(F)|
// ==========================================
subplot(2, 1, 1);
plot(F, mag_Xa, 'b', 'LineWidth', 2);
title("$\text{Magnitude Spectrum } |X_a(F)| = \tau\,\mathrm{sinc}^2(F\tau)$", 'fontsize', 3);
xlabel("$F \text{ (Hz)}$", 'fontsize', 2);
ylabel("$|X_a(F)|$", 'fontsize', 2);
ax1 = gca();
ax1.x_ticks = tlist(["ticks", "locations", "labels"], fticks_pos, fticks_lbl);
ax1.y_ticks = tlist(["ticks", "locations", "labels"], [0, 0.5*tau, tau], ["$0$", "$0.5\tau$", "$\tau$"]);
ax1.data_bounds = [-4/tau, -0.05*tau; 4/tau, 1.15*tau];
xgrid();

// ==========================================
// 2. Phổ pha \angle Xa(F)
// ==========================================
subplot(2, 1, 2);
plot(F, phase_Xa, 'r', 'LineWidth', 2);
title("$\text{Phase Spectrum } \angle X_a(F)$", 'fontsize', 3);
xlabel("$F \text{ (Hz)}$", 'fontsize', 2);
ylabel("$\angle X_a(F) \text{ (rad)}$", 'fontsize', 2);
ax2 = gca();
ax2.x_ticks = tlist(["ticks", "locations", "labels"], fticks_pos, fticks_lbl);
ax2.y_ticks = tlist(["ticks", "locations", "labels"], [-%pi/2, 0, %pi/2], ["$-\frac{\pi}{2}$", "$0$", "$\frac{\pi}{2}$"]);
ax2.data_bounds = [-4/tau, -%pi/2; 4/tau, %pi/2];
xgrid();
