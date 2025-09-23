syms n z a
assume(abs(a) < 1)
X = ztrans(a^n * heaviside( n ), n, z)   % should yield 1/(1 - a*z^-1), |z| > |a|
% Try specific values: a = 0.6, a = -0.8, etc.