% ----- define nulling frequencies -----
w1 = 0.44*pi;
w2 = 0.7*pi;

% ----- design both nulling filters -----
b_null1 = [1 -2*cos(w1) 1];
b_null2 = [1 -2*cos(w2) 1];

% ----- generate input signal -----
n = 0:149;
x = 5*cos(0.2*pi*n) + ...
    12*cos(0.44*pi*n) + ...
    22*cos(0.7*pi*n);

% ----- cascade filtering -----
y1 = filter(b_null1,1,x);   % first nulling filter
y  = filter(b_null2,1,y1);  % second nulling filter

% ----- plot first 40 output samples -----
figure;
stem(0:39, y(1:40), 'filled');
grid on;
title('Output of Cascaded Nulling Filters (First 40 Samples)');
xlabel('n'); ylabel('y[n]');