f = @(x) (x.^3 + 1);
a = input('lower limit: ');
b = input('upper limit: ');

exact = quad(f, a, b);
approx = (b - a) / 2 * (f(a) + f(b));
error = (approx - exact) / approx * 100;

fprintf('Exact = %f\n', exact);
fprintf('Approx = %f\n', approx);
fprintf('Error = %f%%\n', error);
