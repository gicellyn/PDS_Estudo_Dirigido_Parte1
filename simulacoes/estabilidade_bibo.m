
% Sistema Estável: h[n] = (0.5)^n u[n]

n = 0:100;
h = (0.5).^n;
soma_estabilidade = sum(abs(h));

fprintf('Soma absoluta de h[n]: %f\n', soma_estabilidade);
if soma_estabilidade < Inf
    disp('Sistema LTI é BIBO Estável');
end
