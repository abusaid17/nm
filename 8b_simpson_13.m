f = @(x) exp(x);
a = input('lower limit: ');
b = input('upper limit: ');

exact = quad(f, a, b);
h = (b - a) / 2;
c = a + h;
approx = ((b - a) / 6) * (f(a) + 4*f(c) + f(b));
error = (approx - exact) / approx * 100;

fprintf('Exact = %f\n', exact);
fprintf('Approx = %f\n', approx);
fprintf('Error = %f%%\n', error);

