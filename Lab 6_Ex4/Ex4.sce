clc; clear;

function X = dtft(x, n, w)
    X = zeros(w);
    for i = 1:length(x)
        X = X + x(i)*exp(-%i*w*n(i));
    end
endfunction

N = 50;
n = 0:N-1;
d = [1 zeros(1, N-1)];
h = filter(1, [1 0.1 0.2], d);

p = roots(poly([0.2 0.1 1], "z", "coeff"));
mprintf("Cuc: %.4f %+.4fj, do lon %.4f\n", real(p), imag(p), abs(p));

w = (-400:400)*%pi/400;
H = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-%i*2*w));
mprintf("Sai so giua H(w) va tong h(n): %e\n", max(abs(H - dtft(h, n, w))));

w0 = [0 %pi/2 %pi];
Y = clean(1 ./ (1 + 0.1*exp(-%i*w0) + 0.2*exp(-%i*2*w0)));
mprintf("     w       |H(w)|    pha H(w)\n");
for k = 1:3
    mprintf("%7.4f  %9.4f  %9.4f\n", w0(k), abs(Y(k)), atan(imag(Y(k)), real(Y(k))));
end
[Hm, k] = max(abs(H));
mprintf("|H| lon nhat = %.4f tai |w| = %.4f rad\n", Hm, abs(w(k)));

scf(0); clf;
plot2d3(n(1:15), h(1:15));
plot(n(1:15), h(1:15), "bo");
g = gca(); g.data_bounds = [-0.5 -0.3; 14.5 1.2];
title("Dap ung xung h(n)");
xlabel("n"); ylabel("h(n)");
xs2png(gcf(), "Ex4_hn.png");

scf(1); clf;
subplot(2,1,1);
plot(w, abs(H));
title("Pho bien do |H(w)|");
xlabel("w (rad)");
subplot(2,1,2);
plot(w, atan(imag(H), real(H)));
title("Pho pha cua H(w) (rad)");
xlabel("w (rad)");
xs2png(gcf(), "Ex4_pho.png");
