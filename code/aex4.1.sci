A = 1;      // Chuẩn hóa biên độ A = 1
tau = 1;    // Chuẩn hóa chu kỳ tau = 1
k = -5:5;   // Các bậc hài từ -5 đến 5
F = k / tau;
PSD = (4 * A^2) ./ (%pi^2 * (1 - 4 * k.^2).^2);

plot2d3(F, PSD, style=2); // Vẽ dạng xung rời rạc (stem)
plot(F, PSD, 'bo');
title("$\text{Power Spectral Density } S_{xx}(F) \text{ (with } A=1, \tau=1\text{)}$", 'fontsize', 3);
xlabel("$F \text{ (Hz)}$", 'fontsize', 2);
ylabel("$|c_k|^2$", 'fontsize', 2);
xgrid();
