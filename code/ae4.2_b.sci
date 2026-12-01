// 1. Khai báo tham số (a > 0) và hai giá trị A (> 0 và < 0)
A_pos = 1;
A_neg = -1;
a = 2;
Omega = linspace(-15, 15, 1000);

// 2. Tính toán cho A > 0
Xa_pos = (2 * a * A_pos) ./ (a^2 + Omega.^2);
mag_pos = abs(Xa_pos);
phase_pos = atan(imag(Xa_pos), real(Xa_pos));

// 3. Tính toán cho A < 0
Xa_neg = (2 * a * A_neg) ./ (a^2 + Omega.^2);
mag_neg = abs(Xa_neg);
phase_neg = atan(imag(Xa_neg), real(Xa_neg));

// 4. Vẽ phổ biên độ và phổ pha cho A > 0 (Cột trái)
subplot(2, 2, 1);
plot(Omega, mag_pos, 'b', 'LineWidth', 2);
xgrid();
title("$\text{Cau (b), } A > 0\text{: Pho bien do } |X_a(\Omega)|$", "fontsize", 3);
xlabel("$\Omega \text{ (rad/s)}$", "fontsize", 2);
ylabel("$|X_a(\Omega)|$", "fontsize", 2);

subplot(2, 2, 3);
plot(Omega, phase_pos, 'r', 'LineWidth', 2);
xgrid();
set(gca(), "data_bounds", [-15, -4; 15, 4]);
title("$\text{Cau (b), } A > 0\text{: Pho pha } \angle X_a(\Omega)$", "fontsize", 3);
xlabel("$\Omega \text{ (rad/s)}$", "fontsize", 2);
ylabel("$\text{Pha (rad)}$", "fontsize", 2);

// 5. Vẽ phổ biên độ và phổ pha cho A < 0 (Cột phải)
subplot(2, 2, 2);
plot(Omega, mag_neg, 'b', 'LineWidth', 2);
xgrid();
title("$\text{Cau (b), } A < 0\text{: Pho bien do } |X_a(\Omega)|$", "fontsize", 3);
xlabel("$\Omega \text{ (rad/s)}$", "fontsize", 2);
ylabel("$|X_a(\Omega)|$", "fontsize", 2);

subplot(2, 2, 4);
plot(Omega, phase_neg, 'r', 'LineWidth', 2);
xgrid();
set(gca(), "data_bounds", [-15, -4; 15, 4]);
title("$\text{Cau (b), } A < 0\text{: Pho pha } \angle X_a(\Omega)$", "fontsize", 3);
xlabel("$\Omega \text{ (rad/s)}$", "fontsize", 2);
ylabel("$\text{Pha (rad)}$", "fontsize", 2);
