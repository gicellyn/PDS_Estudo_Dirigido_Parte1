pkg load signal; 
n = -10:20;

% 1. Impulso Unitário d[n]
impulso = (n == 0);

% 2. Degrau Unitário u[n]
degrau = (n >= 0);

% 3. Exponencial Complexa x[n] = e^((0.1 + 0.5j)*n)
x_exp = exp((0.1 + 0.5j)*n);

subplot(3,1,1); stem(n, impulso); title('Impulso Unitário \delta[n]');
subplot(3,1,2); stem(n, degrau); title('Degrau Unitário u[n]');
subplot(3,1,3); stem(n, real(x_exp), 'b'); hold on; stem(n, imag(x_exp), 'r--'); title('Exponencial Complexa: Real (Azul) e Imag (Vermelho)');
