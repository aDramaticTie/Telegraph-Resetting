%Telegraphic motion with nonistantaneous resetting: motion with constant a
%to save the figures, use hgexport
%Keep dt=0.01; with NT=1e4 and M=1e4 we need about 11 s
%with M=1e5, we need less NT; at max we can take NT=3e3 for 90 s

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
M=1e5; %number of trials
T=dt*NT;    %Total time
Init=0; %you can change the starting point
x=zeros(1,NT);  %trajectory vector
MOM1=zeros(M,NT+1);
MOM2=MOM1;
MOM3=MOM1;
x(1)=Init;

g=1;  %rate of velocity change
r=1;   %resetting rate
c=1;   %modulus of c
lambda=sqrt(r*(r+2*g))/c;

%Initial parameters of the deterministic motion
om=10; %omega
v=0;

for j=1:M
    R=-1/r*log(1-rand); %reset time
    disp_phase=1;   %controls if we are in the disp phase (==1) or in the
                %return phase
    Tdisp=0;    %time from the last reset
    sigma=round(rand);  %random variable for the sign of c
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
            x(i+1)=x(i)+c*(-1)^sigma*dt;
            Tdisp=Tdisp+dt;
            tmp=rand;
            if tmp<g*dt
                sigma=1-sigma;
            end
            %Otherwise...
        else
            flag=sign(x(i));
            v=v-om^2*x(i)*dt;
            x(i+1)=x(i)+v*dt;
            if sign(x(i+1))~=flag
%             k1v=-om^2*x(i);
%             k2v=-om^2*(x(i)+0.5*k1v*dt);
%             k3v=-om^2*(x(i)+0.5*k2v*dt);
%             k4v=-om^2*(x(i)+k3v*dt);
%             v=v+1/6*(k1v+2*k2v+2*k3v+k4v)*dt;
%             x(i+1)=x(i)+v*dt;
            %if abs(x(i+1))<c*dt
            %if sign(x(i+1))~=flag
                x(i+1)=0;
                disp_phase=1;
                sigma=round(rand);
                v=0;
            end
        end
    end
    MOM3(j,:)=abs(x);
    MOM2(j,:)=abs(x).^(1.8);
    MOM1(j,:)=x.^2;    
end

MM1=zeros(1,NT+1);
MM2=MM1;
MM3=MM1;
for i=1:NT+1
    MM1(i)=mean(MOM1(:,i));
    MM2(i)=mean(MOM2(:,i));
    MM3(i)=mean(MOM3(:,i));
end

M_1_th=(2*om*gamma(1+1)+r*2^1*(gamma(0.5+0.5))^2)/(2*om+pi*r)/lambda;
M_15_th=(2*om*gamma(1+1.8)+r*2^1.8*(gamma(0.5+1.8/2))^2)/(2*om+pi*r)/(lambda^1.8);
MSD_th=(2*om*gamma(1+2)+r*2^2*(gamma(0.5+1))^2)/(2*om+pi*r)/(lambda^2);

figure(1)
%Theoretical values
semilogx((0:dt:T),MSD_th+zeros(1,NT+1),'--b','Linewidth',2);
hold on
semilogx((0:dt:T),M_15_th+zeros(1,NT+1),'--g','Linewidth',2);
semilogx((0:dt:T),M_1_th+zeros(1,NT+1),'--r','Linewidth',2);
%MSD
semilogx((0:dt:T),MM1,'-b','linewidth',2);
%q=1.5
semilogx((0:dt:T),MM2,'-g','Linewidth',2);
%q=1
semilogx((0:dt:T),MM3,'-r','Linewidth',2);
xlabel('$t$','Interpreter','latex','Fontsize',17);
ylabel('$\langle \left| x(t)\right|^q\rangle$','Interpreter',...
    'latex','Fontsize',17);
set(gca,'Position',pos);
toc