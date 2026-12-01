// 1. Định nghĩa tín hiệu tuần hoàn x(n) chu kỳ N = 6
N = 6;
n_1period = -3:2;
x_1period = [0, 1, 2, 3, 2, 1];

// Mở rộng tín hiệu ra 3 chu kỳ (-9 đến 8) để vẽ dạng tuần hoàn
n_plot = -9:8;
x_plot = [x_1period, x_1period, x_1period];

// 2. Tính hệ số DTFS c_k trên 1 chu kỳ k = 0..5 và mở rộng ra k = -6..11
k_1period = 0:5;
c_1period = zeros(1, N);
for idx = 1:N
    k = k_1period(idx);
    c_1period(idx) = (1/N) * sum(x_1period .* exp(-%i * (2*%pi/N) * k * n_1period));
end
// Làm sạch sai số số học rất nhỏ (~1e-16) ở phần thực/ảo
c_1period = clean(c_1period, 1e-12);

k_plot = -6:11;
c_plot = [c_1period, c_1period, c_1period];
mag_c = abs(c_plot);
phase_c = atan(imag(c_plot), real(c_plot));

// 3. Kiểm chứng định lý Parseval (câu b)
P_time = (1/N) * sum(abs(x_1period).^2);
P_freq = sum(abs(c_1period).^2);
mprintf("Cong suat mien thoi gian P_time = %.6f (19/6 = %.6f)\n", P_time, 19/6);
mprintf("Cong suat mien tan so   P_freq = %.6f (19/6 = %.6f)\n", P_freq, 19/6);

// 4. Vẽ tín hiệu rời rạc x(n)
subplot(3, 1, 1);
plot2d3(n_plot, x_plot, style=2);
plot(n_plot, x_plot, 'bo', 'MarkerFaceColor', 'b');
xgrid();
set(gca(), "data_bounds", [-9.5, -0.5; 8.5, 3.6]);
title("$\text{Tin hieu tuan hoan } x(n) \text{ (chu ky } N = 6\text{)}$", "fontsize", 3);
xlabel("$n$", "fontsize", 2);
ylabel("$x(n)$", "fontsize", 2);

// 5. Vẽ phổ biên độ |c_k|
subplot(3, 1, 2);
plot2d3(k_plot, mag_c, style=5);
plot(k_plot, mag_c, 'ro', 'MarkerFaceColor', 'r');
xgrid();
set(gca(), "data_bounds", [-6.5, -0.2; 11.5, 1.8]);
title("$\text{Pho bien do } |c_k|$", "fontsize", 3);
xlabel("$k$", "fontsize", 2);
ylabel("$|c_k|$", "fontsize", 2);

// 6. Vẽ phổ pha \angle c_k
subplot(3, 1, 3);
plot2d3(k_plot, phase_c, style=3);
plot(k_plot, phase_c, 'go', 'MarkerFaceColor', 'g');
xgrid();
set(gca(), "data_bounds", [-6.5, -1; 11.5, 1]);
title("$\text{Pho pha } \angle c_k \text{ (rad)}$", "fontsize", 3);
xlabel("$k$", "fontsize", 2);
ylabel("$\angle c_k \text{ (rad)}$", "fontsize", 2);
