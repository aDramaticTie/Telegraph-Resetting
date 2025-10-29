%Telegraphic motion with nonistantaneous resetting: motion with constant v
%to save the figures, use hgexport
%High r doesn't fit, with dt=5e-2 at max r=5

tic
clear
clc
set(groot,'defaultAxesTickLabelInterpreter','latex');
set(groot,'defaultLegendInterpreter','latex');
set(groot,'defaultAxesFontSize',13);
set(groot,'defaultAxesFontSize',17); %PRE
%pos=[0.11 0.1 0.85 0.85];
pos=[0.11 0.12 0.85 0.85]; %PRE
cc=[0 0.5 0]; %green color

NT=1e6; %number of time steps
M=1e5; %number of trials
Init=0; %you can change the starting point

dt=5e-2;    %duration of a time step
g=1;  %rate of velocity change
c=1;    %modulus of c
r=[0.001 0.003 0.01 0.03 0.1 0.3 1 3];   %resetting rates

%Position of the barrier
b=20*c*dt;

%Final positions
F=zeros(length(r),M);

%Initial parameters of the deterministic motion
a=10;

Tfirst_r=zeros(1,length(r));

for k=1:length(r)
    Tfirst=zeros(1,M);   %first hitting time
    for j=1:M
        x=Init;
        Ttot=0;     %Total evolution time
        sigma=round(rand);  %random variable for the sign of c
    %evolves the trajectory
        for i=1:NT
            tmp1=rand;
            if tmp1<r(k)*dt
                Ttot=Ttot+sqrt(2*abs(x)/a);
                x=Init;
                sigma=round(rand);
            else
                x=x+c*(-1)^sigma*dt;
                Ttot=Ttot+dt;
                tmp2=rand;
                if tmp2<g*dt
                    sigma=1-sigma;
                end
                if abs(x-b)<0.1*dt
                    Tfirst(j)=Ttot;
                    F(k,j)=x;
                    break
                end
            end
        end 
    end
    Tfirst=Tfirst(Tfirst~=0);
    Tfirst_r(k)=mean(Tfirst);
end

r_sample=linspace(0.0005,5,10000);
z=b*sqrt(r_sample.*(r_sample+2*g))/c;
R=2*g./(r_sample+2*g-sqrt(r_sample.*(r_sample+2*g)));
%R=2;

figure(1)
loglog(r,Tfirst_r,'sk','Markersize',7,'MarkerFaceColor','b');hold on
%Instantaneous return
%loglog(r_sample,1./r_sample.*(R.*exp(z)-1),'--k','Linewidth',2);
%Finite return acceleration
loglog(r_sample,1./r_sample.*(R.*exp(z)-1)+...
     0.25*sqrt(2*pi*b/a./z).*(2*R.*cosh(z)+R.*exp(z).*erf(sqrt(z))-...
     R.*exp(-z).*erfi(sqrt(z))+2*exp(-z).*(erfi(sqrt(z))-1))...
     -sqrt(2*b/a),...
     '-','color','b','Linewidth',2);
xlabel('$r$','Interpreter','latex','Fontsize',22);
ylabel('$\langle T\rangle$','Interpreter','latex','Fontsize',22);
set(gca,'Position',pos);
toc