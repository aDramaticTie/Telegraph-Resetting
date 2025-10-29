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

dt=1e-2;    %duration of a time step
NT=1e3; %number of time steps
M=1e4; %number of trials
T=dt*NT;    %Total time
Init=0; %you can change the starting point
x=zeros(1,NT);  %trajectory vector
MSD=zeros(M,NT+1);
x(1)=Init;

g=0.3;
r=1;   %resetting rate
c_mod=10;   %modulus of c
lambda=sqrt(r*(r+2*g))/c_mod;

%Initial parameters of the deterministic motion
v=15;

for j=1:M
    c=c_mod*sign(0.5-rand);   %speed of the telegraphic motion
    R=-1/r*log(1-rand); %reset time
    disp_phase=1;   %controls if we are in the disp phase (==1) or in the
                %return phase
    Tdisp=0;    %time from the last reset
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
            x(i+1)=x(i)+c*dt;
            Tdisp=Tdisp+dt;
            tmp=rand;
            if tmp<g*dt
                c=-c;
            end
        %Otherwise...
        else
            flag=sign(x(i));
            x(i+1)=x(i)-flag*v*dt;
            if sign(x(i+1))~=flag
                disp_phase=1;
                c=c_mod*sign(0.5-rand);
            end
        end
    end
  MSD(j,:)=x.^2;  
end

MM=zeros(1,NT+1);
for i=1:NT+1
    MM(i)=mean(MSD(:,i));
end

MSD_th=gamma(3)/(lambda^2);
figure(2)
semilogy((0:dt:T),MM,'-b','Linewidth',2);
xlabel('$t$','Interpreter','latex','Fontsize',17);
ylabel('$\langle x^2(t)\rangle$','Interpreter','latex','Fontsize',17);
set(gca,'Position',pos);
toc