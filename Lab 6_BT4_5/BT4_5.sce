clc; clear;

N = 8;
n = 0:N-1;
x = 2 + 2*cos(%pi*n/4) + cos(%pi*n/2) + 0.5*cos(3*%pi*n/4);
k = 0:N-1;
c = zeros(k);
for i = 1:N
    c(i) = real(sum(x .* exp(-%i*2*%pi*k(i)*n/N)))/N;
end
c = clean(c);
S = c.^2;
mprintf("  k       c_k    |c_k|^2\n");
for i = 1:N
    mprintf("%3d  %8.4f  %9.4f\n", k(i), c(i), S(i));
end
mprintf("Cong suat mien thoi gian : %.4f\n", sum(x.^2)/N);
mprintf("Cong suat mien tan so    : %.4f\n", sum(S));

m = -8:8;
Sm = S(pmodulo(m, N) + 1);
scf(0); clf;
plot2d3(m, Sm);
plot(m, Sm, "bo");
g = gca(); g.data_bounds = [-9 0; 9 4.5];
title("Mat do pho cong suat |c_k|^2, N = 8");
xlabel("k");
xs2png(gcf(), "BT4_5_psd.png");
