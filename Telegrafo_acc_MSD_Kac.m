%Telegraphic motion with nonistantaneous resetting: motion with constant a
%to save the figures, use hgexport
%Keep dt=0.01; for PDF, choose high M (1e5 or 1e6) and low NT (1e3);
%for MSD, with NT=1e4 and M=1e4 we need about 6 s
%with M=1e5, we need less NT; at max we can take NT=3e3 for 75 s

tic
clear
clc
close all
set(groot,'defaultAxesTickLabelInterpreter','latex');
set(groot,'defaultLegendInterpreter','latex');
set(groot,'defaultAxesFontSize',13)
pos=[0.11 0.1 0.85 0.85];
cc1=[0.49 0.18 0.56]; %purple
cc2=[0.3 0.75 0.93]; %light blue
cc3=[0.93 0.69 0.13]; %gold

dt=1e-2;    %duration of a time step
NT=3e3; %number of time steps
M=1e5; %number of trials
T=dt*NT;    %Total time
Init=0; %you can change the starting point
x=zeros(1,NT);  %trajectory vector
x(1)=Init;

%Moments vector
MOM1=zeros(M,NT+1);
MOM2=MOM1;
MOM3=MOM1;


%Final postion vector
xf=zeros(1,M);

g=1;  %rate of velocity change
r=1;   %resetting rate
c=1;   %modulus of c
lambda=sqrt(r*(r+2*g))/c;

%Initial parameters of the deterministic motion
a=1;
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
            v=v+a*dt;
            x(i+1)=x(i)-flag*v*dt;
            if sign(x(i+1))~=flag
                disp_phase=1;
                sigma=round(rand);
                v=0;
            end
        end
    end
    xf(j)=abs(x(i+1));
    MOM3(j,:)=abs(x);
    MOM2(j,:)=abs(x).^(1.8);
    MOM1(j,:)=x.^2;    
end

%Build the histogram for the PDF, using histcounts
bins=25;
D_bin=(max(xf))/bins;
[F,xx]=histcounts(xf,bins);
xx=movmean(xx,2);
xx=xx(2:end);
Pdf=F/sum(F)/D_bin;

figure(1)
semilogy(xx,Pdf,'sb','Markersize',5);hold on
x_sample=linspace(0,max(xf),1000);
plot(x_sample,lambda*exp(-lambda*abs(x_sample)),'-r','Linewidth',2);
xlabel('$x$','Interpreter','latex','Fontsize',17);
ylabel('$P(x)$','Interpreter','latex','Fontsize',17);


MM1=zeros(1,NT+1);
MM2=MM1;
MM3=MM1;
for i=1:NT+1
    MM1(i)=mean(MOM1(:,i));
    MM2(i)=mean(MOM2(:,i));
    MM3(i)=mean(MOM3(:,i));
end

M_15_th=gamma(2.8)/(lambda^1.8);
M_1_th=gamma(2)/lambda;
MSD_th=gamma(3)/(lambda^2);

figure(2)
%Theoretical values
semilogx((0:dt:T),MSD_th+zeros(1,NT+1),'--','color',cc1,'Linewidth',2);
hold on
semilogx((0:dt:T),M_15_th+zeros(1,NT+1),'--','color',cc2,'Linewidth',2);
semilogx((0:dt:T),M_1_th+zeros(1,NT+1),'--','color',cc3,'Linewidth',2);
%MSD
semilogx((0:dt:T),MM1,'-','color',cc1,'linewidth',2);
%q=1.5
semilogx((0:dt:T),MM2,'-','color',cc2,'Linewidth',2);
%q=1
semilogx((0:dt:T),MM3,'-','color',cc3,'Linewidth',2);
xlabel('$t$','Interpreter','latex','Fontsize',17);
ylabel('$\langle \left| x(t)\right|^q\rangle$','Interpreter',...
    'latex','Fontsize',17);
set(gca,'Position',pos);
toc