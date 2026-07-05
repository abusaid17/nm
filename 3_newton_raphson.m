x_i = 0;
for i = 1:100
    f_xi = exp(-x_i) - x_i;
    fp_xi = -exp(-x_i) - 1;
    x_new = x_i - (f_xi / fp_xi);
    error = ((x_new - x_i) / x_new) * 100;
    
    if (error <= 1.0)
        break;
    end
    x_i = x_new;
end
step = i
root = x_new

