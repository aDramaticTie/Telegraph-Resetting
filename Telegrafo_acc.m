%Telegraphic motion with nonistantaneous resetting: motion with constant a
%to save the figures, use hgexport

tic
clear
clc
close all
set(groot,'defaultAxesTickLabelInterpreter','latex');
set(groot,'defaultLegendInterpreter','latex');
set(groot,'defaultAxesFontSize',13)
pos=[0.11 0.1 0.85 0.85];

dt=1e-2;    %duration of a time step
NT=3e3; %number of time steps
T=dt*NT;    %Total time
Init=0; %you can change the starting point
x=zeros(1,NT);  %trajectory vector
x(1)=Init;

c=10;   %speed of the telegraphic motion
gamma=10;    %rate of the c switch
r=1;   %resetting rate

disp_phase=1;   %controls if we are in the disp phase (==1) or in the
                %return phase
sigma=round(rand);

%Initial parameters of the deterministic motion
a=1;
v=0;

%evolves the trajectory
for i=1:NT
    %Check: if the reset time has been reached...
    tmp1=rand;
    if tmp1<r*dt
        disp_phase=0;
        sigma=round(rand);
    end
    %If we are in the disp_phase...
    if disp_phase==1
        x(i+1)=x(i)+c*dt*(-1)^sigma;
        tmp=rand;
        if tmp<gamma*dt
            sigma=1-sigma;
        end
    %Otherwise...
    else
        flag=sign(x(i));
        v=v+a*dt;
        x(i+1)=x(i)-flag*v*dt;
        if abs(x(i+1))<v*dt
            disp_phase=1;
            sigma=round(rand);
            v=0;
        end
    end
end

figure(1)
plot((0:dt:T),x,'-k','Linewidth',2);
xlabel('$t$','Interpreter','latex','Fontsize',17);
ylabel('$x(t)$','Interpreter','latex','Fontsize',17);
set(gca,'Position',pos);

toc