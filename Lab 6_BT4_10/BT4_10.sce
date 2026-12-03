clc; clear;

function x = idtft(X, w, n)
    x = zeros(n);
    for i = 1:length(n)
        x(i) = real(sum(X .* exp(%i*w*n(i))))/length(w);
    end
endfunction

M = 16000;
w = ((0:M-1) + 0.5)*2*%pi/M - %pi;
v = abs(w);
n = -20:20;
d = bool2s(n == 0);

w0 = %pi/4;
Xa = bool2s(v > w0);
xa = d - (w0/%pi)*sinc(w0*n);

Xb = cos(w).^2;
xb = 0.5*d + 0.25*bool2s(abs(n) == 2);

wc = %pi/2;
dw = %pi/4;
Xc = bool2s(v >= wc - dw/2 & v <= wc + dw/2);
xc = (dw/%pi)*sinc(dw*n/2) .* cos(wc*n);

p = %pi/8;
Xd = 2*bool2s(v <= p) + bool2s(v > p & v <= 3*p) + bool2s(v > 6*p & v <= 7*p) + 2*bool2s(v > 7*p);
xd = 2*d + sinc(p*n)/8 + 3*sinc(3*p*n)/8 - 6*sinc(6*p*n)/8 - 7*sinc(7*p*n)/8;

mprintf("Sai so cau a: %e\n", max(abs(xa - idtft(Xa, w, n))));
mprintf("Sai so cau b: %e\n", max(abs(xb - idtft(Xb, w, n))));
mprintf("Sai so cau c: %e\n", max(abs(xc - idtft(Xc, w, n))));
mprintf("Sai so cau d: %e\n", max(abs(xd - idtft(Xd, w, n))));
mprintf("  n       x_a       x_b       x_c       x_d\n");
for i = find(n >= 0 & n <= 4)
    mprintf("%3d  %8.4f  %8.4f  %8.4f  %8.4f\n", n(i), clean(xa(i)), clean(xb(i)), clean(xc(i)), clean(xd(i)));
end

scf(0); clf;
subplot(2,2,1);
plot2d3(n, xa);
plot(n, xa, "b.");
g = gca(); g.data_bounds = [-21 -0.3; 21 0.9];
title("a) w0 = pi/4");
subplot(2,2,2);
plot2d3(n, xb);
plot(n, xb, "b.");
g = gca(); g.data_bounds = [-21 0; 21 0.6];
title("b)");
subplot(2,2,3);
plot2d3(n, xc);
plot(n, xc, "b.");
g = gca(); g.data_bounds = [-21 -0.3; 21 0.3];
title("c) w0 = pi/2, dw = pi/4");
subplot(2,2,4);
plot2d3(n, xd);
plot(n, xd, "b.");
g = gca(); g.data_bounds = [-21 -0.2; 21 1];
title("d)");
xs2png(gcf(), "BT4_10_xn.png");
