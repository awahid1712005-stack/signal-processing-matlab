function sys = my_second_order_tf(zeta, wn)
% my_second_order_tf
% Returns standard second order transfer function

num = wn^2;
den = [1 2*zeta*wn wn^2];

sys = tf(num, den);

end