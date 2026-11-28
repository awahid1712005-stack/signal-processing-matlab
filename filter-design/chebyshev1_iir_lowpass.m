clc;
clear;
close all;

%% 1. GIVEN SPECIFICATIONS
Fs = 8000;          % Sampling frequency (Hz)
Fp = 1000;          % Passband edge (Hz)
Fs_stop = 1500;     % Stopband edge (Hz)
Ap = 1;             % Passband ripple (dB)
As = 40;            % Stopband attenuation (dB)

%% 2. NORMALIZE FREQUENCIES
Wp = Fp/(Fs/2);     % Normalized passband frequency
Ws = Fs_stop/(Fs/2);% Normalized stopband frequency

%% 3. FIND MINIMUM FILTER ORDER
[n, Wn] = cheb1ord(Wp, Ws, Ap, As);

fprintf('Filter Order = %d\n', n);
fprintf('Cutoff Frequency = %.4f\n', Wn);

%% 4. DESIGN CHEBYSHEV TYPE I FILTER
[b, a] = cheby1(n, Ap, Wn);

%% 5. FREQUENCY RESPONSE
figure;
freqz(b, a, 1024, Fs);
title('Chebyshev Type I Frequency Response');

%% 6. MAGNITUDE RESPONSE IN dB
[H, f] = freqz(b, a, 1024, Fs);
figure;
plot(f, 20*log10(abs(H)));
grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Magnitude Response (dB)');

%% 7. POLE-ZERO PLOT
figure;
zplane(b, a);
title('Pole-Zero Plot');

%% 8. GENERATE SAMPLE NOISY SIGNAL (if not provided)
t = 0:1/Fs:1;

% Desired low-frequency signal (e.g., 200 Hz)
s = sin(2*pi*200*t);

% High-frequency noise (e.g., 2000 Hz)
v = 0.5*sin(2*pi*2000*t);

% Noisy signal
x = s + v;

%% 9. APPLY FILTER
y = filter(b, a, x);

%% 10. TIME-DOMAIN PLOTS
figure;

subplot(3,1,1);
plot(t, x);
title('Noisy Signal x(t)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3,1,2);
plot(t, y);
title('Filtered Signal y(t)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3,1,3);
plot(t, s);
title('Original Clean Signal s(t)');
xlabel('Time (s)');
ylabel('Amplitude');

%% 11. OPTIONAL: COMPARE IN FREQUENCY DOMAIN
figure;

X = fft(x);
Y = fft(y);

f_axis = (0:length(X)-1)*(Fs/length(X));

subplot(2,1,1);
plot(f_axis, abs(X));
title('Spectrum of Noisy Signal');
xlim([0 3000]);

subplot(2,1,2);
plot(f_axis, abs(Y));
title('Spectrum of Filtered Signal');
xlim([0 3000]);