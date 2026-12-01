clear; clc; clf;

// 1. Định nghĩa tín hiệu x(n) ban đầu trên trục chung n = -5..3
n = -5:3;
x = [0, 0, 1, 0, -1, 2, 3, 0, 0]; // x(-3)=1, x(-2)=0, x(-1)=-1, x(0)=2, x(1)=3

// 2. Tính thành phần chẵn x_e(n) và lẻ x_o(n)
x_rev = x($:-1:1); // x(-n) vì trục n = -5..3 đối xứng quanh 0
// Chỉnh lại x(-n) chính xác theo chỉ số n = -5..3 (n_rev = 5..-3)
// Với n = -5..3, x(-n) tại n=-3..5 lần lượt là [0, 0, 3, 2, -1, 0, 1, 0, 0]
x_minus_n = [0, 0, 3, 2, -1, 0, 1, 0, 0];

xe = 0.5 * (x + x_minus_n);
xo = 0.5 * (x - x_minus_n);

// 3. Xây dựng y(n) = -j*xo(n) + xe(n + 2) trên trục n = -5..3
// Dịch trái xe đi 2 mẫu: xe(n + 2)
xe_shift = [xe(3:$), 0, 0];
y = -%i * xo + xe_shift;

// 4. Kiểm chứng lại phổ Y(w) = X_I(w) + X_R(w)*exp(j*2*w)
w = linspace(-%pi, %pi, 500);
Xw = zeros(w);
Yw_direct = zeros(w);
for idx = 1:length(w)
    Xw(idx) = sum(x .* exp(-%i * w(idx) * n));
    Yw_direct(idx) = sum(y .* exp(-%i * w(idx) * n));
end
Yw_formula = imag(Xw) + real(Xw) .* exp(%i * 2 * w);
mprintf("Sai so kiem chung pho max|Y_formula - Y_dtft| = %e\n", max(abs(Yw_formula - Yw_direct)));

// 5. Vẽ đồ thị x(n), phần thực Re{y(n)} và phần ảo Im{y(n)}
subplot(3, 1, 1);
plot2d3(n, x, style=2);
plot(n, x, 'bo', 'MarkerFaceColor', 'b');
xgrid();
set(gca(), "data_bounds", [-5.5, -1.5; 3.5, 3.6]);
title("$\text{Tin hieu goc } x(n)$", "fontsize", 3);
xlabel("$n$", "fontsize", 2);
ylabel("$x(n)$", "fontsize", 2);

subplot(3, 1, 2);
plot2d3(n, real(y), style=5);
plot(n, real(y), 'ro', 'MarkerFaceColor', 'r');
xgrid();
set(gca(), "data_bounds", [-5.5, -0.5; 3.5, 2.5]);
title("$\text{Phan thuc } \text{Re}\{y(n)\}$", "fontsize", 3);
xlabel("$n$", "fontsize", 2);
ylabel("$\text{Re}\{y(n)\}$", "fontsize", 2);

subplot(3, 1, 3);
plot2d3(n, imag(y), style=3);
plot(n, imag(y), 'go', 'MarkerFaceColor', 'g');
xgrid();
set(gca(), "data_bounds", [-5.5, -2.5; 3.5, 2.5]);
title("$\text{Phan ao } \text{Im}\{y(n)\}$", "fontsize", 3);
xlabel("$n$", "fontsize", 2);
ylabel("$\text{Im}\{y(n)\}$", "fontsize", 2);
