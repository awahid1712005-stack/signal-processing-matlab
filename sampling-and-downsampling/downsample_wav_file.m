[x,Fs] = audioread('input.wav');
n_values = [2 4 6 8];         %downsampling factors

figure;
for k=1:length(n_values)
    n=n_values(k);          %current downsampling factor
    
    y=downsample(x, n);     %downsample signal
    Fsnew=Fs/n;           %new sampling frequency
    
    t=(0:length(y)-1)/Fsnew;  %time axis
    Tplot=0.05;
    idx=t<=Tplot;           %first0.05 seconds
    
    
    subplot(length(n_values),1,k)
    plot(t(idx), y(idx));
    grid on;
    title('Downsampled Signal');
    xlabel('Time (s)');
    ylabel('Amplitude');
    disp(['Sampling Frequency Fs = ' num2str(Fsnew) ' Hz']); %displays the sampling frequency

disp(['Duration = ' num2str(length(y)/Fsnew) ' seconds']); %calculates and displays the total duration

end
