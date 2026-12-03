clc; clear;

function X = Xa(F, tau)
    X = tau*ones(F);
    k = find(F <> 0);
    X(k) = tau*(sin(%pi*F(k)*tau) ./ (%pi*F(k)*tau)).^2;
endfunction

tau = 1;
t = (-10000:10000)*tau/10000;
x = 1 - abs(t)/tau;
F0 = [0 0.25 0.5 1 1.5];
mprintf("    F    Xa(F) tich phan so   Xa(F) cong thuc\n");
for i = 1:length(F0)
    Xs = inttrap(t, x.*cos(2*%pi*F0(i)*t));
    mprintf("%5.2f   %15.8f   %15.8f\n", F0(i), Xs, Xa(F0(i), tau));
end

Tp = 4;
t = (-5000:4999)*Tp/10000;
xp = (1 - abs(t)/tau) .* bool2s(abs(t) <= tau);
k = -8:8;
c = zeros(k);
for i = 1:length(k)
    c(i) = real(sum(xp .* exp(-%i*2*%pi*k(i)*t/Tp)))/length(t);
end
c_ct = Xa(k/Tp, tau)/Tp;

mprintf("  k    c_k (tong so)    Xa(k/Tp)/Tp\n");
for i = find(k >= 0)
    mprintf("%3d   %13.8f   %13.8f\n", k(i), c(i), c_ct(i));
end
disp("Sai so lon nhat = " + string(max(abs(c - c_ct))));

F = (-400:400)/100;
X = Xa(F, tau);
scf(0); clf;
subplot(3,1,1);
t1 = (-300:300)/100;
plot(t1, (1 - abs(t1)/tau) .* bool2s(abs(t1) <= tau));
title("x(t), tau = 1");
xlabel("t");
subplot(3,1,2);
plot(F, abs(X));
title("Pho bien do |Xa(F)|");
xlabel("F (Hz)");
subplot(3,1,3);
plot(F, atan(zeros(X), X));
a = gca(); a.data_bounds = [-4 -%pi; 4 %pi];
title("Pho pha cua Xa(F) (rad)");
xlabel("F (Hz)");
xs2png(gcf(), "BT4_3_pho.png");

scf(1); clf;
subplot(2,1,1);
t2 = (-600:600)/100;
xt = zeros(t2);
for m = -2:2
    xt = xt + (1 - abs(t2 - m*Tp)/tau) .* bool2s(abs(t2 - m*Tp) <= tau);
end
plot(t2, xt);
title("xp(t) tuan hoan, Tp = 4");
xlabel("t");
subplot(2,1,2);
plot2d3(k/Tp, c);
plot(k/Tp, c, "bo");
F2 = (-250:250)/100;
plot(F2, Xa(F2, tau)/Tp, "r--");
a = gca(); a.data_bounds = [-2.5 0; 2.5 0.28];
title("c_k (vach) va duong bao Xa(F)/Tp (net dut)");
xlabel("F (Hz)");
xs2png(gcf(), "BT4_3_ck.png");
