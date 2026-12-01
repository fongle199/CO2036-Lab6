
// 1. Khởi tạo vector tần số chuẩn hóa omega từ -pi đến pi
w = linspace(-%pi, %pi, 1000);

// 2. Tính biến đổi Fourier H(e^{j*omega}) của đáp ứng xung h(n)
z_inv = exp(-%i * w);
H = 1 ./ (1 + 0.1 * z_inv + 0.2 * (z_inv .^ 2));

// 3. Tính phổ biên độ và phổ pha (radian)
mag_H = abs(H);
phase_H = atan(imag(H), real(H)); // Góc pha trong khoảng [-pi, pi]

// 4. Vẽ phổ biên độ
subplot(2, 1, 1);
plot(w, mag_H, 'b', 'LineWidth', 2);
xgrid();
title("$\text{Pho bien do } |H(e^{j\omega})|$", "fontsize", 3);
xlabel("$\omega (rad/sample)$", "fontsize", 2);
ylabel("$|H(e^{j\omega})|$", "fontsize", 2);

// 5. Vẽ phổ pha
subplot(2, 1, 2);
plot(w, phase_H, 'r', 'LineWidth', 2);
xgrid();
title("$\text{Pho pha } \angle H(e^{j\omega})$", "fontsize", 3);
xlabel("$\omega (rad/sample)$", "fontsize", 2);
ylabel("Pha (rad)", "fontsize", 2);
