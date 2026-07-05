x = 1;
y = 2;
h = input('Enter step size h = ');

for i = 1:10
    result = y + h * (3*x*x + 1);
    if (x == 2)
        break;
    end
    x = x + h;
    if (x == 2)
        break;
    end
    y = result;
end

fprintf('Result = %f\n', result);
