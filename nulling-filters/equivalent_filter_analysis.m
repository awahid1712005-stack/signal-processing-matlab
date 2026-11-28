
w1 = 0.44*pi;
w2 = 0.7*pi;


b_null1 = [1 -2*cos(w1) 1];
b_null2 = [1 -2*cos(w2) 1];


b_eq = conv(b_null1, b_null2);

% ----- input signal -----
n = 0:149;
x = 5*cos(0.2*pi*n) + ...
    12*cos(0.44*pi*n) + ...
    22*cos(0.7*pi*n);

% ----- filter output -----
y = filter(b_eq, 1, x);

% ===== compute analytical output parameters =====
omega_test = 0.2*pi;
k = 0:length(b_eq)-1;
H_test = sum(b_eq .* exp(-1j*omega_test*k));

A   = 5*abs(H_test);      % amplitude after filtering
phi = angle(H_test);      % phase shift

% ----- analytical signal -----
n2 = 5:40;
y_formula = A*cos(0.2*pi*n2 + phi);

% ----- comparison plot -----
figure;
plot(n2, y(n2+1), 'b', 'LineWidth', 1.5); hold on;
plot(n2, y_formula, 'r--', 'LineWidth', 1.5);
grid on;
legend('Filtered Output','Analytical Formula');
title('Verification of Output Signal');
xlabel('n'); ylabel('y[n]');