clc; clear; close all;

%% Parameters
fs = 2000;
Tdur = 2;
t = 0:1/fs:Tdur-1/fs;

%% Signal x9 (triangular wave)
x = 4*(2*abs(2*(5*t - floor(5*t + 0.5))) - 1);

%% ===============================
% Part B — Periodicity
% ===============================
f0 = 5;
T0 = 1/f0;
isPeriodic = true;

%% ===============================
% Part C — Energy and Power
% ===============================
Energy = sum(abs(x).^2)/fs;
Power  = mean(abs(x).^2);

signalType = "Power Signal";

%% ===============================
% Part D — Frequency Analysis
% ===============================
N = length(x);
f = (-N/2:N/2-1)*(fs/N);
Xf = fftshift(fft(x));

% PSD
[PSD,f_psd] = periodogram(x,[],[],fs);

%% ===============================
% Part E — Noise Analysis
% ===============================
rng(0);
noise = 0.5*randn(size(x));
x_noisy = x + noise;

% SNR
signal_power = mean(x.^2);
noise_power  = mean(noise.^2);
SNR = 10*log10(signal_power/noise_power);

% Correlation
R = corrcoef(x,x_noisy);
corr_coeff = R(1,2);

%% ===============================
% Plots
% ===============================
figure;
plot(t,x,'LineWidth',1.2);
grid on;
title('x_9(t) Original Signal');

figure;
plot(f,abs(Xf)/N,'LineWidth',1.2);
grid on;
title('FFT of x_9(t)');

figure;
plot(f_psd,10*log10(PSD),'LineWidth',1.2);
grid on;
title('PSD of x_9(t)');

figure;
plot(t,x_noisy,'LineWidth',1.2);
grid on;
title('Noisy x_9(t)');

%% Display
disp('===== Signal x9 Results =====');
disp(['Periodic: ', num2str(isPeriodic)]);
disp(['Fundamental Period T0 = ', num2str(T0), ' s']);
disp(['Energy (finite window) = ', num2str(Energy)]);
disp(['Average Power = ', num2str(Power)]);
disp(['Signal Type: ', signalType]);
disp(['SNR (dB) = ', num2str(SNR)]);
disp(['Correlation = ', num2str(corr_coeff)]);