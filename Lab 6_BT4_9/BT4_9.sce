clc; clear;

function X = dtft(x, n, w)
    X = zeros(w);
    for i = 1:length(x)
        X = X + x(i)*exp(-%i*w*n(i));
    end
endfunction

w = (-599.5:599.5)*%pi/600;
z = exp(-%i*w);

Xa = (1 - z.^6) ./ (1 - z);
ea = max(abs(Xa - dtft(ones(1,6), 0:5, w)));

n = -60:0;
Xb = 2 ./ (2 - exp(%i*w));
eb = max(abs(Xb - dtft(2.^n, n, w)));

n = -4:40;
Xc = 256*exp(%i*4*w) ./ (1 - 0.25*z);
ec = max(abs(Xc - dtft(0.25.^n, n, w)));

al = 0.8;
w0 = %pi/4;
n = 0:200;
Xd = al*sin(w0)*z ./ (1 - 2*al*cos(w0)*z + al^2*z.^2);
ed = max(abs(Xd - dtft(al.^n .* sin(w0*n), n, w)));

n = -200:200;
P1 = (1 - al^2) ./ (1 - 2*al*cos(w - w0) + al^2);
P2 = (1 - al^2) ./ (1 - 2*al*cos(w + w0) + al^2);
Xe = (P1 - P2)/(2*%i);
ee = max(abs(Xe - dtft(al.^abs(n) .* sin(w0*n), n, w)));

nf = -4:4;
xf = 2 - 0.5*nf;
Xf = 2 + 4*(cos(w) + cos(2*w) + cos(3*w) + cos(4*w)) + %i*(sin(w) + 2*sin(2*w) + 3*sin(3*w) + 4*sin(4*w));
ef = max(abs(Xf - dtft(xf, nf, w)));

ng = -2:2;
xg = -2:2;
Xg = -2*%i*(sin(w) + 2*sin(2*w));
eg = max(abs(Xg - dtft(xg, ng, w)));

A = 1;
M = 4;
n = -M:M;
Xh = A*(M*sin((M + 0.5)*w) ./ sin(w/2) + (sin((M + 1)*w/2) ./ sin(w/2)).^2);
eh = max(abs(Xh - dtft(A*(2*M + 1 - abs(n)), n, w)));

ten = ["a" "b" "c" "d" "e" "f" "g" "h"];
e = [ea eb ec ed ee ef eg eh];
for i = 1:8
    mprintf("Cau %s: sai so lon nhat = %e\n", ten(i), e(i));
end

scf(0); clf;
subplot(3,1,1);
plot2d3(0:5, ones(1,6));
plot(0:5, ones(1,6), "bo");
g = gca(); g.data_bounds = [-3 0; 8 1.2];
title("a) x(n) = u(n) - u(n-6)");
subplot(3,1,2);
plot(w, abs(Xa));
title("Pho bien do");
subplot(3,1,3);
plot(w, atan(imag(Xa), real(Xa)));
title("Pho pha (rad)");
xlabel("w (rad)");
xs2png(gcf(), "BT4_9a.png");

scf(1); clf;
subplot(3,1,1);
plot2d3(nf, xf);
plot(nf, xf, "bo");
g = gca(); g.data_bounds = [-5 0; 5 4.5];
title("f) x(n) = 2 - n/2, |n| <= 4");
subplot(3,1,2);
plot(w, abs(Xf));
title("Pho bien do");
subplot(3,1,3);
plot(w, atan(imag(Xf), real(Xf)));
title("Pho pha (rad)");
xlabel("w (rad)");
xs2png(gcf(), "BT4_9f.png");

scf(2); clf;
subplot(3,1,1);
plot2d3(ng, xg);
plot(ng, xg, "bo");
g = gca(); g.data_bounds = [-4 -2.5; 4 2.5];
title("g) x(n) = {-2, -1, 0, 1, 2}");
subplot(3,1,2);
plot(w, abs(Xg));
title("Pho bien do");
subplot(3,1,3);
plot(w, atan(imag(Xg), real(Xg)));
title("Pho pha (rad)");
xlabel("w (rad)");
xs2png(gcf(), "BT4_9g.png");
