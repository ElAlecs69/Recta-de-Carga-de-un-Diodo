clc; clear; close all;

% Parámetros del circuito
V = 9;          % Voltaje de la fuente (V)
R = 180;        % Resistencia en serie (Ohms)

% Parámetros del diodo
Is = 1e-12;      % Corriente de saturación inversa (A)
n = 1;           % Factor de idealidad (1 para diodo ideal)
Vt = 0.026;      % Voltaje térmico (V) a temperatura ambiente

% Rango de voltajes para la curva del diodo
Vd = linspace(0, 0.8, 1000); % Voltaje en el diodo (V)

% Ecuación del diodo (corriente en función del voltaje)
Id_diodo = Is * (exp(Vd / (n * Vt)) - 1); % Corriente en el diodo (A)

% Ecuación de la recta de carga
Id_carga = (V - Vd) / R; % Corriente en la resistencia (A)

% Gráfica de la curva del diodo y la recta de carga
figure;
plot(Vd, Id_diodo * 1e3, 'b', 'LineWidth', 2); % Curva del diodo (en mA)
hold on;
plot(Vd, Id_carga * 1e3, 'r--', 'LineWidth', 2); % Recta de carga (en mA)
xlabel('Voltaje en el diodo (V_D)');
ylabel('Corriente (I_D) [mA]');
title('Recta de Carga y Curva del Diodo');
legend('Curva del Diodo', 'Recta de Carga');
grid on;

% Encontrar el punto de operación (intersección)
[Vd_op, Id_op] = findIntersection(Vd, Id_diodo, Id_carga);
fprintf('Punto de operación:\n');
fprintf('  Voltaje en el diodo (V_D): %.4f V\n', Vd_op);
fprintf('  Corriente en el diodo (I_D): %.4f mA\n', Id_op * 1e3);

% Graficar el punto de operación
plot(Vd_op, Id_op * 1e3, 'ko', 'MarkerSize', 10, 'LineWidth', 2);
text(Vd_op + 0.02, Id_op * 1e3 + 0.5, ...
    sprintf('(%.3f V, %.3f mA)', Vd_op, Id_op * 1e3), ...
    'FontSize', 10);

% Función para encontrar la intersección
function [Vd_op, Id_op] = findIntersection(Vd, Id_diodo, Id_carga)
    % Encontrar el punto donde la diferencia es mínima
    [~, idx] = min(abs(Id_diodo - Id_carga));
    Vd_op = Vd(idx);
    Id_op = Id_diodo(idx);
end 

