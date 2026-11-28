%task 4
%task 4 is just downsampling task 3

%recordings
a = audiorecorder(22050,16,1);
disp('Recording will start in 3 seconds');
pause(3); 
disp('Recording started');
recordblocking(a,5);
disp('Recording stopped');
x =  getaudiodata(a);

name="audiofile.wav"; %ENTER NAME HERE PLEASE
audiowrite(name,x,22050); 
%ENTER PWD in Command Window TO FIND THE PATH WHERE THE .wav IS SAVED
%recordings end

n_values = [2 4 6 8];         %downsampling factors
figure;
for k=1:length(n_values)
    n=n_values(k);          %current downsampling factor
   
    y=downsample(x, n);     %downsample signal
    Fsnew=22050/n;           %new sampling frequency
   
    Tplot = 0.05;

t = (0:length(y)-1)/Fsnew;   % Time axis
idx = t <= Tplot;            % Select first 0.05 seconds

subplot(length(n_values),1,k)
plot(t(idx), y(idx));        % Plot only selected portion
grid on;
title('Downsampled Signal');
xlabel('Time (s)');
ylabel('Amplitude')
   
    subplot(length(n_values),1,k)
    plot(t, y);
    grid on;
    title('Downsampled Signal');
    xlabel('Time (s)');
    ylabel('Amplitude');
    disp(['Sampling Frequency Fs = ' num2str(Fsnew) ' Hz']); %displays the sampling frequency
disp(['Duration = ' num2str(length(y)/Fsnew) ' seconds']); %calculates and displays the total duration
end