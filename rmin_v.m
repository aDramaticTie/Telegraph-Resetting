%TEST: find the min of a function
%with 1000 points, about 0.18s
%il valore ad a infinito è 0.4680. Con v=1000 si arriva a 0.4678
%Ci metto 110s per fare 1e6 punti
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
v=logspace(-3,3,10000);
g=10;%0.1,0.2,0.3,0.4,0.5,1,10
c=1;

rmin=zeros(1,numel(v));
min=rmin;

%w=b*sqrt(r*(r+2*g))/c
%R=1+sqrt(r/(r+2*g))

for i=1:numel(v)

fun=@(r) 1./r.*(exp(b/c*sqrt(r.*(r+2*g))).*(1+sqrt(r./(r+2*g)))-1)+...
    b/v(i)*((2*(1+sqrt(r./(r+2*g))).*sinh(b/c*sqrt(r.*(r+2*g))))./...
    (b/c*sqrt(r.*(r+2*g)))-1+sqrt(r./(r+2*g)).*...
    ((2*exp(-b/c*sqrt(r.*(r+2*g)))-1)./(b/c*sqrt(r.*(r+2*g)))));
rmin(i)=fminsearch(fun,0);
min(i)=fun(rmin(i));

end

figure(1)
loglog(v,rmin,'-','color','r','Linewidth',2);
xlabel('$v$','interpreter','latex','fontsize',22);
ylabel('$r^*$','interpreter','latex','fontsize',22);
set(gca,'position',pos);
toc