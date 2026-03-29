n = 0:10;
x1 = randn(1, 11); x2 = randn(1, 11);
a = 2; b = 3;

% Sistema: y[n] = x[n]^2 (Não-linear)
sys = @(x) x.^2;

y_comb = sys(a*x1 + b*x2);
y_sep  = a*sys(x1) + b*sys(x2);

if max(abs(y_comb - y_sep)) < 1e-10
    disp('O sistema é Linear');
else
    disp('O sistema é Não-Linear');
end