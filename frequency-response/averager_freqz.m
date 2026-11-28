% Part (c)
bb = (1/4)*ones(1,4);
ww = linspace(-pi, pi, 400);

HH = freqz(bb,1,ww);

figure;
subplot(2,1,1);
plot(ww, abs(HH));
title('Magnitude Response using freqz');

subplot(2,1,2);
plot(ww, angle(HH));
title('Phase Response using freqz');
xlabel('\omega');