ww = -pi:(pi/500):pi;
HH = freqz((1/4)*ones(1,4),1,ww);

idx = find(abs(HH) < 1e-6);
zero_freqs = ww(idx)

figure;
plot(ww, abs(HH));
title('Magnitude Response with Zeros');
xlabel('\omega'); ylabel('|H|');
grid on;