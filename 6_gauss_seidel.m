
%3x1 - 0.1x2 - 0.2x3 = 7.85
%0.1x1 + 7x2 - 0.3x3 = -19.3
%0.3x1 - 0.2x2 + 10x3 = 71.4
a1=input('coefficient of x1 1st equation:');
b1=input('coefficient of x2 1st equation:');
c1=input('coefficient of x3 1st equation:');
d1=input('right hand side of 1st equation:');
a2=input('coefficient of x1 2nd equation:');
b2=input('coefficient of x2 2nd equation:');
c2=input('coefficient of x3 2nd equation:');
d2=input('right hand side of 2nd equation:');
a3=input('coefficient of x1 3rd equation:');
b3=input('coefficient of x2 3rd equation:');
c3=input('coefficient of x3 3rd equation:');
d3=input('right hand side of 3rd equation:');
x1 = 0; x2 = 0; x3 = 0;
for i = 1:100
    x1_new = (d1 - b1*x2 - c1*x3) / a1;
    x2_new = (d2 - c2*x3 - a2*x1) / b2;
    x3_new = (d3 - a3*x1 - b3*x2) / c3;
    e1 = abs((x1_new - x1) / x1_new) * 100;
    e2 = abs((x2_new - x2) / x2_new) * 100;
    e3 = abs((x3_new - x3) / x3_new) * 100;
    if (e1 <= 1 && e2 <= 1 && e3 <= 1)
        break;
    else
        x1 = x1_new;
        x2 = x2_new;
        x3 = x3_new;
    end
    step = i;
end
x1 = x1_new
x2 = x2_new
x3 = x3_new
step = i