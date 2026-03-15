tspan = [0 10];
x0 = [0 0 0];

[t,x] = ode45(@Motor_de_corriente_continua, tspan, x0);

ia    = x(:,1);
omega = x(:,2);  
theta = x(:,3);  

Kt = 0.01;
b  = 0.0012;
J  = 0.001;

alpha = (Kt.*ia - b.*omega) ./ J; 

figure
plot(t, theta , 'LineWidth', 1.5); hold on
plot(t, omega, 'LineWidth', 1.5);
plot(t, alpha, 'LineWidth', 1.5);
hold off

legend('posicion','velocidad','aceleracion', 'Location','best')
grid on

figure
subplot(3,1,1)
plot(t, theta, 'LineWidth', 1.5)
title('Posicion')
grid on

subplot(3,1,2)
plot(t, omega, 'LineWidth', 1.5)
title('Velocidad')
grid on

subplot(3,1,3)
plot(t, alpha, 'LineWidth', 1.5)
title('Aceleracion')
grid on