clc
clear

% Example parameters
Ja = 1;
J2 = 1;
J3 = 1;
JL = 1;

D  = 1;
DL = 1;
K  = 1;

N1 = 1;
N2 = 1;
N3 = 1;
N4 = 1;

% Gear ratios
n1 = N2/N1;
n2 = N4/N3;

% Equivalent parameters
Jeq = Ja + J2*n1^2 + J3 + JL*n2^2;
Deq = D + DL*n2^2;

% Symbolic transfer function
syms s

TF = 1 / (Jeq*s^2 + Deq*s + K)

pretty(TF)
