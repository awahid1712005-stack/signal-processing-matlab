clc
clear

num = [8 4 1];
den = [24 172 200 76 15];

syms s

Num = poly2sym(num,s);
Den = poly2sym(den,s);

TF = Num/Den