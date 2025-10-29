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
cc=[0 0.5 0];

dt=1e-2;    %duration of a time step
NT=1e3; %number of time steps
M=1e7; %number of trials
T=dt*NT;    %Total time
Init=0; %you can change the starting point

%Final postion vector
xf=zeros(1,M);

g=1;  %rate of velocity change
r=1.5;   %resetting rate
c=1;   %modulus of c
lambda=sqrt(r*(r+2*g))/c;

%Initial parameters of the deterministic motion
om=1; %omega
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
             v=v-om^2*x*dt;
             x=x+v*dt;
             if sign(x)~=flag
%             k1v=-om^2*x(i);
%             k2v=-om^2*(x(i)+0.5*k1v*dt);
%             k3v=-om^2*(x(i)+0.5*k2v*dt);
%             k4v=-om^2*(x(i)+k3v*dt);
%             v=v+1/6*(k1v+2*k2v+2*k3v+k4v)*dt;
%             x(i+1)=x(i)+v*dt;
%             if abs(x(i+1))<v*dt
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
semilogy(xx,Pdf,'ok','Markersize',7,'MarkerFaceColor','r');hold on
limx=max(max(xf),abs(min(xf)));
x_sample=linspace(-limx,limx,10000);
semilogy(x_sample,0.01*(0.5/r*exp(-lambda*abs(x_sample))+0.5/om*besselk(0,lambda*abs(x_sample))...
    )*lambda/(1/r+pi/2/om),'--','color','k','Linewidth',2);
xlabel('$x$','Interpreter','latex','Fontsize',22);
ylabel('$P(x,t)$','Interpreter','latex','Fontsize',22);
set(gca,'Position',pos);
toc