figure
hold on

wn = 1;
zeta_values = [0 0.5 1 2];

for i = 1:length(zeta_values)
    sys = my_second_order_tf(zeta_values(i), wn);
    
    if zeta_values(i) == 0
        step(sys,10)   % required for undamped
    else
        step(sys)
    end
    
    info = stepinfo(sys);
    
    fprintf('\nSet 3 — zeta = %.1f\n', zeta_values(i));
    disp(info)
end

legend('zeta=0','zeta=0.5','zeta=1','zeta=2')
title('Set 3: wn = 1')
grid on