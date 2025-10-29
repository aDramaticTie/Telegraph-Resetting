%Telegraphic motion with nonistantaneous resetting: motion with constant v
%to save the figures, use hgexport

tic
clear
clc
close all
set(groot,'defaultAxesTickLabelInterpreter','latex');
set(groot,'defaultLegendInterpreter','latex');
set(groot,'defaultAxesFontSize',13)
pos=[0.11 0.1 0.85 0.85];

dt=1e-1;    %duration of a time step
NT=1e3; %number of time steps
T=dt*NT;    %Total time
Init=0; %you can change the starting point
x=zeros(1,NT);  %trajectory vector
x(1)=Init;

c=1;   %speed of the telegraphic motion
P1=0.5;
gamma=P1/dt;    %rate of the c switch
P2=0.05;
r=P2/dt;   %resetting rate
R=-1/r*log(1-rand); %reset time
sigma=round(rand);

disp_phase=1;   %controls if we are in the disp phase (==1) or in the
                %return phase
Tdisp=0;

%Initial parameters of the deterministic motion
v=1;

%evolves the trajectory
for i=1:NT
    %Check: if the reset time has been reached...
    if Tdisp>=R
        disp_phase=0;
        Tdisp=0;
        R=-1/r*log(1-rand);
    end
    %If we are in the disp_phase...
    if disp_phase==1
        x(i+1)=x(i)+c*dt*(-1)^sigma;
        Tdisp=Tdisp+dt;
        tmp=rand;
        if tmp<gamma*dt
            sigma=1-sigma;
        end
    %Otherwise...
    else
        flag=sign(x(i));
        x(i+1)=x(i)-flag*v*dt;
        if sign(x(i+1))~=0
            disp_phase=1;
            sigma=round(rand);
        end
    end
end

figure(1)
plot((0:dt:T),x,'-b','Linewidth',2);
xlabel('$t$','Interpreter','latex','Fontsize',17);
ylabel('$x(t)$','Interpreter','latex','Fontsize',17);
set(gca,'Position',pos);

toc