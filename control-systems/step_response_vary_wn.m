figure
hold on

zeta = 1;
wn_values = [1 2 5];

for i = 1:length(wn_values)
    sys = my_second_order_tf(zeta, wn_values(i));
    step(sys)
    info = stepinfo(sys);
    
    fprintf('\nSet 2 — wn = %.1f\n', wn_values(i));
    disp(info)
end

legend('wn=1','wn=2','wn=5')
title('Set 2: zeta = 1')
grid on
