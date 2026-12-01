// Các tần số góc omega trong khoảng [-pi, pi)
w_k = [-3*%pi/4, -%pi/2, -%pi/4, 0, %pi/4, %pi/2, 3*%pi/4];

// Công suất tương ứng tại mỗi tần số |c_k|^2
P_k = [1/16, 1/4, 1, 4, 1, 1/4, 1/16];

// Vẽ dạng vạch xung (stem)
plot2d3(w_k, P_k, style=5);
plot(w_k, P_k, 'ro', 'MarkerSize', 6);

// Cấu hình trục hoành theo bội số của pi
xticks_pos = [-%pi, -3*%pi/4, -%pi/2, -%pi/4, 0, %pi/4, %pi/2, 3*%pi/4, %pi];
xticks_lbl = ["$-\pi$", "$-\frac{3\pi}{4}$", "$-\frac{\pi}{2}$", "$-\frac{\pi}{4}$", "$0$", "$\frac{\pi}{4}$", "$\frac{\pi}{2}$", "$\frac{3\pi}{4}$", "$\pi$"];

title("$\text{Power Density Spectrum } P_{xx}(\omega)$", 'fontsize', 3);
xlabel("$\omega \text{ (rad/sample)}$", 'fontsize', 2);
ylabel("$\text{Power } |c_k|^2$", 'fontsize', 2);

ax = gca();
ax.x_ticks = tlist(["ticks", "locations", "labels"], xticks_pos, xticks_lbl);
ax.data_bounds = [-%pi, 0; %pi, 4.5];
xgrid();
