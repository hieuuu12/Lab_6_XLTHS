clc; clear;

A = 1;
tau = 1;

t = (0:9999)*tau/10000;
x = A*abs(sin(%pi*t/tau));

k = -5:5;
c = zeros(k);
for i = 1:length(k)
    c(i) = real(sum(x .* exp(-%i*2*%pi*k(i)*t/tau)))/length(t);
end
c_ct = 2*A ./ (%pi*(1 - 4*k.^2));

mprintf("  k    c_k (tong so)   c_k (cong thuc)\n");
for i = 1:length(k)
    mprintf("%3d   %13.8f   %13.8f\n", k(i), c(i), c_ct(i));
end

P = sum(x.^2)/length(t);
m = -1000:1000;
Ps = sum((2*A ./ (%pi*(1 - 4*m.^2))).^2);
mprintf("Cong suat theo thoi gian : %.8f\n", P);
mprintf("Tong |c_k|^2, |k|<=1000  : %.8f\n", Ps);
mprintf("A^2/2                    : %.8f\n", A^2/2);

scf(0); clf;
subplot(3,1,1);
t1 = -tau:tau/200:2*tau;
plot(t1, A*abs(sin(%pi*t1/tau)));
title("x(t) = A|sin(pi t/tau)|, A = 1, tau = 1");
xlabel("t");
subplot(3,1,2);
plot2d3(k/tau, abs(c_ct));
plot(k/tau, abs(c_ct), "bo");
a = gca(); a.data_bounds = [-5.5 0; 5.5 0.7];
title("Pho bien do |c_k|");
xlabel("F (Hz)");
subplot(3,1,3);
pha = atan(zeros(c_ct), c_ct);
plot2d3(k/tau, pha);
plot(k/tau, pha, "bo");
a = gca(); a.data_bounds = [-5.5 0; 5.5 3.5];
title("Pho pha cua c_k (rad)");
xlabel("F (Hz)");
xs2png(gcf(), "BT4_1_pho.png");

scf(1); clf;
S = c_ct.^2;
plot2d3(k/tau, S);
plot(k/tau, S, "bo");
a = gca(); a.data_bounds = [-5.5 0; 5.5 0.45];
title("Mat do pho cong suat |c_k|^2");
xlabel("F (Hz)"); ylabel("S(F)");
xs2png(gcf(), "BT4_1_psd.png");
