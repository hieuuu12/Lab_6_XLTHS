clc; clear;

function X = dtft(x, n, w)
    X = zeros(w);
    for i = 1:length(x)
        X = X + x(i)*exp(-%i*w*n(i));
    end
endfunction

n = -7:7;
x = zeros(n);
x(n >= -3 & n <= 1) = [1 0 -1 2 3];
xr = x($:-1:1);
xe = (x + xr)/2;
xo = (x - xr)/2;
y = [xe(3:$) 0 0] - %i*xo;

mprintf("  n    Re y(n)    Im y(n)\n");
for i = find(n >= -5 & n <= 3)
    mprintf("%3d  %9.2f  %9.2f\n", n(i), real(y(i)), imag(y(i)));
end

w = (-200:200)*%pi/200;
X = dtft(x, n, w);
Y = dtft(y, n, w);
Y1 = imag(X) + real(X).*exp(%i*2*w);
mprintf("Sai so giua Y(w) va XI + XR*exp(j2w): %e\n", max(abs(Y - Y1)));

scf(0); clf;
subplot(3,1,1);
plot2d3(n, x);
plot(n, x, "bo");
g = gca(); g.data_bounds = [-8 -1.5; 8 3.5];
title("x(n)");
subplot(3,1,2);
plot2d3(n, real(y));
plot(n, real(y), "bo");
g = gca(); g.data_bounds = [-8 0; 8 2.5];
title("Phan thuc cua y(n)");
subplot(3,1,3);
plot2d3(n, imag(y));
plot(n, imag(y), "bo");
g = gca(); g.data_bounds = [-8 -2.5; 8 2.5];
title("Phan ao cua y(n)");
xlabel("n");
xs2png(gcf(), "BT4_11_yn.png");
