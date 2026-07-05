x_i = 1;
delta = 0.01;
x_prev = 0;
for i = 1:100
    d_xi = x_i * delta;
    x_pert = x_i + d_xi;
    f_xi = exp(-x_i) - x_i;
    f_pert = exp(-x_pert) - x_pert;
    x_new = x_i - (d_xi * f_xi) / (f_pert - f_xi);
    error = abs((x_new - x_prev) / x_new) * 100;
    if (error <= 1)
        break;
    end
    x_prev = x_new;
    x_i = x_new;
end
step = i
root = x_new
