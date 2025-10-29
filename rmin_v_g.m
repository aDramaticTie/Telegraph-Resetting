%TEST: find the min of a function
%with 1e5 points, about 10s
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
v=1;
g=logspace(-4,4,10000);
c=1000;

rmin=zeros(1,numel(g));
min=rmin;

%w=sqrt(r*(r+2*g))/c
%R=1+sqrt(r/(r+2*g))

for i=1:numel(g)
fun=@(r) 1./r.*(exp(b/c*sqrt(r.*(r+2*g(i)))).*(1+sqrt(r./(r+2*g(i))))-1)+...
    b/v*((2*(1+sqrt(r./(r+2*g(i)))).*sinh(b/c*sqrt(r.*(r+2*g(i)))))./...
    (b/c*sqrt(r.*(r+2*g(i))))-1+sqrt(r./(r+2*g(i))).*...
    ((2*exp(-b/c*sqrt(r.*(r+2*g(i))))-1)./(b/c*sqrt(r.*(r+2*g(i))))));
rmin(i)=fminsearch(fun,0);
min(i)=fun(rmin(i));
end

figure(2)
loglog(g,rmin,'-','color','r','Linewidth',2);
xlabel('$\gamma$','interpreter','latex','fontsize',22);
ylabel('$r^*$','interpreter','latex','fontsize',22);
set(gca,'position',pos);
toc