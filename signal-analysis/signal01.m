clc; clear; close all;

%% Parameters
fs = 2000;              % Sampling frequency (Hz)
Tdur = 2;               % Duration (seconds)
t = 0:1/fs:Tdur-1/fs;

%% Signal x1
x = 5*sin(2*pi*10*t + pi/6);

%% ===============================
% Part B — Classification
% ===============================

f0 = 10;                % Hz
T0 = 1/f0;              % Fundamental period

% Mathematical check
x_shift = 5*sin(2*pi*10*(t+T0) + pi/6);
periodicity_error = max(abs(x - x_shift));

if periodicity_error < 1e-10
    isPeriodic = true;
else
    isPeriodic = false;
end

%% ===============================
% Part C — Energy and Power
% ===============================

Energy = sum(abs(x).^2)/fs;
Power  = mean(abs(x).^2);

if isPeriodic && Power > 0
    signalType = "Power Signal";
elseif Energy < Inf
    signalType = "Energy Signal";
else
    signalType = "Neither";
end

%% ===============================
% Part D — Frequency Analysis
% ===============================

N = length(x);
f = (-N/2:N/2-1)*(fs/N);
Xf = fftshift(fft(x));

% PSD using periodogram
[PSD,f_psd] = periodogram(x,[],[],fs);

%% ===============================
% Part E — Noise Analysis
% ===============================

rng(0);                        % reproducible
noise = 0.5*randn(size(x));    % Gaussian noise
x_noisy = x + noise;

% SNR
signal_power = mean(x.^2);
noise_power  = mean(noise.^2);
SNR = 10*log10(signal_power/noise_power);

% Correlation coefficient
R = corrcoef(x, x_noisy);
corr_coeff = R(1,2);

%% ===============================
% Plots
% ===============================

% Original signal
figure;
plot(t,x,'LineWidth',1.2);
grid on;
title('x_1(t) Original Signal');
xlabel('Time (s)');
ylabel('Amplitude');

% FFT
figure;
plot(f,abs(Xf)/N,'LineWidth',1.2);
grid on;
title('FFT of x_1(t)');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

% PSD
figure;
plot(f_psd,10*log10(PSD),'LineWidth',1.2);
grid on;
title('PSD of x_1(t)');
xlabel('Frequency (Hz)');
ylabel('Power/Frequency (dB/Hz)');

% Noisy signal
figure;
plot(t,x_noisy,'LineWidth',1.2);
grid on;
title('Noisy x_1(t)');
xlabel('Time (s)');
ylabel('Amplitude');

%% ===============================
% Display Results
% ===============================

disp('===== Signal x1 Results =====');
disp(['Periodic: ', num2str(isPeriodic)]);
disp(['Fundamental Period T0 = ', num2str(T0), ' s']);
disp(['Energy = ', num2str(Energy)]);
disp(['Average Power = ', num2str(Power)]);
disp(['Signal Type: ', signalType]);
disp(['SNR (dB) = ', num2str(SNR)]);
disp(['Correlation = ', num2str(corr_coeff)]);