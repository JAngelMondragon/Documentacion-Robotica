clear all; close all; clc

%% Trayectorias para x 
%Condiciones iniciales y finales
xo=0.7364; xf=0.4823; 
vo=0; aco=0; 
vf=0; acf=0;
to=0; tf=5; h=0.001; % h = Paso de integracion

%Matriz de tiempos
A=[to^5 to^4 to^3 to^2 to 1;...
    5*to^4 4*to^3 3*to^2 2*to 1 0;...
    20*to^3 12*to^2 6*to 2 0 0;...
    tf^5 tf^4 tf^3 tf^2 tf 1;...
    5*tf^4 4*tf^3 3*tf^2 2*tf 1 0;...
    20*tf^3 12*tf^2 6*tf 2 0 0];

%Vector de condiciones
B=[xo;vo;aco;xf;vf;acf];

%X=A\B;% es lo mismo que X=inv(A)*B Calcula inversa de A y multiplica por B
X=inv(A)*B;
a5=X(1)
a4=X(2)
a3=X(3)
a2=X(4)
a1=X(5)
a0=X(6)

%% Trayectorias para y 
%Condiciones iniciales y finales
yo=-0.18245; yf=-0.1732;
voy=0; acoy=0; 
vfy=0; acfy=0;
to=0; tf=10; h=0.001;

%Matriz de tiempos
Ay=[to^5 to^4 to^3 to^2 to 1;...
    5*to^4 4*to^3 3*to^2 2*to 1 0;...
    20*to^3 12*to^2 6*to 2 0 0;...
    tf^5 tf^4 tf^3 tf^2 tf 1;...
    5*tf^4 4*tf^3 3*tf^2 2*tf 1 0;...
    20*tf^3 12*tf^2 6*tf 2 0 0];

%Vector de condiciones
By=[yo;voy;acoy;yf;vfy;acfy];

%X=A\B;% es lo mismo que X=inv(A)*B Calcula inversa de A y multiplica por B
Y=inv(Ay)*By;
a5y=Y(1)
a4y=Y(2)
a3y=Y(3)
a2y=Y(4)
a1y=Y(5)
a0y=Y(6)