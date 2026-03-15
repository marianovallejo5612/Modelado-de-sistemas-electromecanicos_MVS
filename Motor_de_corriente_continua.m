function der_x = Motor_de_corriente_continua(t, x)

    Ra = 2;
    Kt = 0.01;
    b = 0.0012;
    La = 0.023;
    Ke = 0.01;
    J = 0.001;
    Vin = 12;

    der_x = zeros(3,1);
    der_x(1) = (1/La) * ( Vin - Ra*x(1) - Ke*x(2) );
    der_x(2) = (1/J)  * ( Kt*x(1) - b*x(2) );
    der_x(3) = x(2);

end
