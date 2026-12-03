clc; clear;

function X = dtft(x, n, w)
    X = zeros(w);
    for i = 1:length(x)
        X = X + x(i)*exp(-%i*w*n(i));
    end
endfunction

w = (-399.5:399.5)*%pi/400;
X1 = 1 ./ (1 - 0.1*exp(-%i*w));
X2 = 1 + exp(-%i*w) + exp(-%i*2*w) + exp(-%i*3*w);

n = 0:30;
mprintf("Sai so X1 so voi tong truc tiep: %e\n", max(abs(X1 - dtft(0.1.^n, n, w))));
mprintf("Sai so X2 so voi tong truc tiep: %e\n", max(abs(X2 - dtft([1 1 1 1], 0:3, w))));

w0 = [0 %pi/4 %pi/2 %pi];
Y1 = clean(1 ./ (1 - 0.1*exp(-%i*w0)));
Y2 = clean(dtft([1 1 1 1], 0:3, w0));
mprintf("     w       |X1|    pha X1      |X2|    pha X2\n");
for k = 1:4
    mprintf("%7.4f  %8.4f  %8.4f  %8.4f  %8.4f\n", w0(k), abs(Y1(k)), atan(imag(Y1(k)), real(Y1(k))), abs(Y2(k)), atan(imag(Y2(k)), real(Y2(k))));
end

scf(0); clf;
subplot(2,1,1);
plot(w, abs(X1));
title("Pho bien do |X1(w)|");
xlabel("w (rad)");
subplot(2,1,2);
plot(w, atan(imag(X1), real(X1)));
title("Pho pha cua X1(w) (rad)");
xlabel("w (rad)");
xs2png(gcf(), "Ex3_x1.png");

scf(1); clf;
subplot(2,1,1);
plot(w, abs(X2));
title("Pho bien do |X2(w)|");
xlabel("w (rad)");
subplot(2,1,2);
plot(w, atan(imag(X2), real(X2)));
title("Pho pha cua X2(w) (rad)");
xlabel("w (rad)");
xs2png(gcf(), "Ex3_x2.png");
