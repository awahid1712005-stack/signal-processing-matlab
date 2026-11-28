% Frequency vector
ww = linspace(-pi, pi, 400);

% Analytical frequency response (final form)
H = ((2*cos(0.5*ww) + 2*cos(1.5*ww))/4) .* exp(-1j*1.5*ww);

% Plot magnitude and phase
figure;

subplot(2,1,1);
plot(ww, abs(H), 'LineWidth', 1.5);
grid on;
title('Magnitude Response of 4-Point Averager');
xlabel('\omega'); ylabel('|H(e^{j\omega})|');

subplot(2,1,2);
plot(ww, angle(H), 'LineWidth', 1.5);
grid on;
title('Phase Response of 4-Point Averager');
xlabel('\omega'); ylabel('Phase(H)');