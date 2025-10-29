%TEST: find the min of a function
%with 10000 points, about 1s
%il valore a om infinito è 0.4680. Con om=1000 si arriva a 0.4671
tic

%Use 17 as Fontsize for axis label
set(groot,'defaultAxesTickLabelInterpreter','latex');
set(groot,'defaultLegendInterpreter','latex');
set(groot,'defaultAxesFontSize',17);
pos=[0.12 0.12 0.85 0.85];
or=[1 0.41 0.16];
gr=[0 0.5 0];
vi=[0.72 0.27 1];

b=1;
om=logspace(-3,3,10000);
g=100;
c=1;

rmin=zeros(1,numel(om));
min=rmin;

%w=b*sqrt(r*(r+2*g))/c
%R=1+sqrt(r/(r+2*g))

for i=1:numel(om)

fun=@(r) (1./r+pi./(2*om(i))).*(exp(b/c*sqrt(r.*(r+2*g))).*(1+sqrt(r./(r+2*g)))-1);
rmin(i)=fminsearch(fun,0);
min(i)=fun(rmin(i));

end

figure(1)
loglog(om,rmin,'-','color','r','Linewidth',2);
xlabel('$\omega$','interpreter','latex','fontsize',22);
ylabel('$r^*$','interpreter','latex','fontsize',22);
set(gca,'position',pos);
toc