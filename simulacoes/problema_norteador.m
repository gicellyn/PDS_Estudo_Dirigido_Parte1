t = 0:0.1:10;
sinal_puro = sin(t); % Fenômeno físico
ruido = 0.2 * randn(size(t)); % Ruído do sensor
sinal_amostrado = sinal_puro + ruido;

% Filtro de média móvel simples (Causal)
y = filter(ones(1,3)/3, 1, sinal_amostrado);

plot(t, sinal_amostrado, 'g', t, y, 'r', 'LineWidth', 2);
legend('Sinal do Sensor (Ruído)', 'Sinal Processado (Filtro Causal)');
title('Processamento Digital de Sinal de Sensor');


