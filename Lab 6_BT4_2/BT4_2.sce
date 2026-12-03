clc; clear;

A = 1;
a = 1;
t = (0:30000)/1000;
F0 = [0 0.25 0.5 1];
mprintf("   F    |Xa| so    |Xa| ct    |Xb| so    |Xb| ct\n");
for i = 1:length(F0)
    re = inttrap(t, A*exp(-a*t).*cos(2*%pi*F0(i)*t));
    im = -inttrap(t, A*exp(-a*t).*sin(2*%pi*F0(i)*t));
    m1 = A/sqrt(a^2 + (2*%pi*F0(i))^2);
    m2 = 2*a*A/(a^2 + (2*%pi*F0(i))^2);
    mprintf("%5.2f  %9.6f  %9.6f  %9.6f  %9.6f\n", F0(i), sqrt(re^2 + im^2), m1, 2*re, m2);
end

F = (-300:300)/100;
Xa = A ./ (a + %i*2*%pi*F);
Xb = 2*a*A ./ (a^2 + (2*%pi*F).^2);

scf(0); clf;
subplot(2,2,1);
plot(F, abs(Xa));
title("a) Pho bien do");
xlabel("F (Hz)");
subplot(2,2,2);
plot(F, atan(imag(Xa), real(Xa)));
title("a) Pho pha (rad)");
xlabel("F (Hz)");
subplot(2,2,3);
plot(F, abs(Xb));
title("b) Pho bien do");
xlabel("F (Hz)");
subplot(2,2,4);
plot(F, atan(zeros(Xb), Xb));
g = gca(); g.data_bounds = [-3 -%pi; 3 %pi];
title("b) Pho pha (rad)");
xlabel("F (Hz)");
xs2png(gcf(), "BT4_2_pho.png");
