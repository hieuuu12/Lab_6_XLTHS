clc; clear;

N = 10;
n = 0:N-1;
x = 0.5.^n;
h = [1 1];

y = conv(x, h);
y = y(1:N);
y_ct = 0.5.^n + 0.5.^(n-1).*bool2s(n >= 1);
disp("y(n) tu conv() va tu cong thuc:");
disp([n' y' y_ct']);
disp("Sai so lon nhat = " + string(max(abs(y - y_ct))));

w = (-200:200)*%pi/200;
H = 1 + exp(-%i*w);
X = 1 ./ (1 - 0.5*exp(-%i*w));
Y = H .* X;

w0 = [0 %pi/2 %pi];
Y0 = (1 + exp(-%i*w0)) ./ (1 - 0.5*exp(-%i*w0));
mprintf("     w        |Y(w)|     pha Y(w)\n");
for k = 1:3
    mprintf("%8.4f   %10.6f   %10.6f\n", w0(k), abs(Y0(k)), atan(imag(Y0(k)), real(Y0(k))));
end

scf(0); clf;
plot2d3(n, y);
plot(n, y_ct, "r*");
a = gca(); a.data_bounds = [-0.5 0; 9.5 1.7];
title("y(n): conv() (vach) va cong thuc (*)");
xlabel("n"); ylabel("y(n)");
xs2png(gcf(), "Ex5_yn.png");

scf(1); clf;
subplot(2,1,1);
plot(w, abs(Y));
a = gca(); a.data_bounds = [-%pi 0; %pi 4.2];
title("Pho bien do |Y(w)|");
xlabel("w (rad)"); ylabel("|Y(w)|");
subplot(2,1,2);
plot(w, atan(imag(Y), real(Y)));
a = gca(); a.data_bounds = [-%pi -2; %pi 2];
title("Pho pha cua Y(w)");
xlabel("w (rad)"); ylabel("rad");
xs2png(gcf(), "Ex5_pho.png");
