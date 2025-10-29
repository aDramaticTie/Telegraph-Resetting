%Telegraphic motion with nonistantaneous resetting: motion with constant v
%to save the figures, use hgexport

tic
clear
clc
close all
set(groot,'defaultAxesTickLabelInterpreter','latex');
set(groot,'defaultLegendInterpreter','latex');
set(groot,'defaultAxesFontSize',13) %For PRE, 17
pos=[0.11 0.1 0.85 0.85];
%posPRE=[0.11 0.12 0.85 0.85];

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
v=0;
om=1;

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
        k1v=-om^2*x(i);
        k2v=-om^2*(x(i)+0.5*k1v*dt);
        k3v=-om^2*(x(i)+0.5*k2v*dt);
        k4v=-om^2*(x(i)+k3v*dt);
        v=v+1/6*(k1v+2*k2v+2*k3v+k4v)*dt;
        x(i+1)=x(i)+v*dt;
        if abs(x(i+1))<c*dt
            
            disp_phase=1;
            sigma=round(rand);
            v=0;
        end
    end
end

figure(1)
plot((0:dt:T),x,'-k','Linewidth',2);
xlabel('$t$','Interpreter','latex','Fontsize',17);  %For PRE, 22
ylabel('$x(t)$','Interpreter','latex','Fontsize',17);   %For PRE, 22
set(gca,'Position',posPRE);

toc