clc
clear
close all

%% Parameters
fs = 20;                  % Sampling frequency
Ts = 1/fs;                % Sampling time
t = 0:Ts:5;               % Time vector

A = 1;                    % Amplitude
f = 2;                    % Frequency in Hz

bits = 3;                 
L = 2^bits;               % Number of levels

%% Original Signal
x = A*sin(2*pi*f*t);

%% Quantization
step = 2/L;               % Step size = 0.25

xq = step * round(x/step);

%% Encoding
index = round((xq + 1)/step);

index(index > L-1) = L-1;
index(index < 0) = 0;

encoded = de2bi(index,bits,'left-msb');

%% Decoding
decoded_index = bi2de(encoded,'left-msb');

xd = decoded_index*step - 1;

%% Reconstruction Filter
[b,a] = butter(2,0.3);

xr = filter(b,a,xd);

%% Plots
figure

subplot(4,1,1)
plot(t,x)
title('Original Signal')
grid on

subplot(4,1,2)
stem(t,xq)
title('Quantized Signal')
grid on

subplot(4,1,3)
stem(t,xd)
title('Decoded Signal')
grid on

subplot(4,1,4)
plot(t,xr)
title('Reconstructed Signal')
grid on