x_l = 0;
x_u = 1;
er = input('Enter an error: ');
for i = 1:100
    f_l = exp(-x_l) - x_l;
    f_u = exp(-x_u) - x_u;
    x_r = (f_u * x_l - f_l * x_u) / (f_u - f_l);
    error = abs((x_r - x_u) / x_r) * 100;
    x_l = x_u;
    x_u = x_r;
    if (error <= er)
        break;
    end
end
error
fprintf('The root is: %f\n', x_u);


