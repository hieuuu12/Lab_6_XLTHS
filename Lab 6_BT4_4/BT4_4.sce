clc; clear;

N = 6;
x = [3 2 1 0 1 2];
n = 0:N-1;
k = 0:N-1;
c = zeros(k);
for i = 1:N
    c(i) = sum(x .* exp(-%i*2*%pi*k(i)*n/N))/N;
end
c = clean(c);
mprintf("  k     |c_k|    pha c_k\n");
for i = 1:N
    mprintf("%3d  %9.6f  %8.4f\n", k(i), abs(c(i)), atan(imag(c(i)), real(c(i))));
end
mprintf("Cong suat mien thoi gian : %.6f\n", sum(x.^2)/N);
mprintf("Cong suat mien tan so    : %.6f\n", sum(abs(c).^2));

m = -9:9;
xm = x(pmodulo(m, N) + 1);
cm = c(pmodulo(m, N) + 1);

scf(0); clf;
subplot(3,1,1);
plot2d3(m, xm);
plot(m, xm, "bo");
g = gca(); g.data_bounds = [-10 0; 10 3.5];
title("x(n), chu ky N = 6");
xlabel("n");
subplot(3,1,2);
plot2d3(m, abs(cm));
plot(m, abs(cm), "bo");
title("Pho bien do |c_k|");
xlabel("k");
subplot(3,1,3);
plot(m, atan(imag(cm), real(cm)), "bo");
g = gca(); g.data_bounds = [-9 -%pi; 9 %pi];
title("Pho pha (rad)");
xlabel("k");
xs2png(gcf(), "BT4_4_pho.png");
