%Telegraphic motion with nonistantaneous resetting: motion with constant a
%to save the figures, use hgexport
%Keep dt=0.01; for PDF, choose high M (1e5 or 1e6) and low NT (1e3);

tic
clear
clc
set(groot,'defaultAxesTickLabelInterpreter','latex');
set(groot,'defaultLegendInterpreter','latex');
set(groot,'defaultAxesFontSize',13)
pos=[0.11 0.1 0.85 0.85];
cc1=[0.49 0.18 0.56]; %purple
cc2=[0.3 0.75 0.93]; %light blue
cc3=[0.93 0.69 0.13]; %gold

dt=1e-2;    %duration of a time step
NT=5e2; %number of time steps
M=1e7; %number of trials
T=dt*NT;    %Total time
Init=0; %you can change the starting point

%Final postion vector
xf=zeros(1,M);

g=1;  %rate of velocity change
r=2;   %resetting rate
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
    x=Init;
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
            x=x+c*(-1)^sigma*dt;
            Tdisp=Tdisp+dt;
            tmp=rand;
            if tmp<g*dt
                sigma=1-sigma;
            end
        %Otherwise...
        else
            flag=sign(x);
            v=v+a*dt;
            x=x-flag*v*dt;
            if sign(x)~=flag
                disp_phase=1;
                sigma=round(rand);
                v=0;
            end
        end
    end
    xf(j)=x;  
end

%Build the histogram for the PDF, using histcounts
bins=22;
D_bin=(max(xf)-min(xf))/bins;
[F,xx]=histcounts(xf,bins);
xx=movmean(xx,2);
xx=xx(2:end);
Pdf=F/sum(F)/D_bin;

figure(10)
%semilogy(xx,Pdf,'ok','Markersize',7,'MarkerFaceColor','b');
semilogy(xx,Pdf,'-','color','b','linewidth',1);
hold on
limx=max(max(xf),abs(min(xf)));
x_sample=linspace(-limx,limx,10000);
plot(x_sample,0.5*lambda*exp(-lambda*abs(x_sample)),'--k','Linewidth',2);
xlabel('$x$','Interpreter','latex','Fontsize',17);
ylabel('$P(x)$','Interpreter','latex','Fontsize',17);
set(gca,'Position',pos);
toc