% Part (b)
ww = linspace(-pi, pi, 400);

H = (1/4)*(1 + exp(-1j*ww) + exp(-1j*2*ww) + exp(-1j*3*ww));

figure;
subplot(2,1,1);
plot(ww, abs(H));
title('Magnitude Response (Direct)');
xlabel('\omega'); ylabel('|H|');

subplot(2,1,2);
plot(ww, angle(H));
title('Phase Response (Direct)');
xlabel('\omega'); ylabel('Phase');