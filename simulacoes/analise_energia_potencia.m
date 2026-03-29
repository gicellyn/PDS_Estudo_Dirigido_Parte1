n = 0:50;
x = (0.8).^n; % Sinal de energia (exponencial decrescente)

E = sum(abs(x).^2);
P = sum(abs(x).^2) / length(x);

fprintf('Energia Total (E): %.4f\n', E);
fprintf('Potência Média (P): %.4f\n', P);

stem(n, x); title('Sinal Exponencial: x[n] = 0.8^n');