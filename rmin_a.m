%TEST: find the min of a function
%with 100 points, about 30s
%il valore ad a infinito è 0.4680. Con a=10000 si arriva a 0.463, poi
%cresce molto lentamente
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
a=linspace(1,10000,100);
g=1;
c=1;

rmin=zeros(1,numel(a));
min=rmin;

%w=b*sqrt(r.*(r+2*g))/c
%R=1+sqrt(r./(r+2*g))

for i=1:numel(a)

fun=@(r) 1./r.*(exp(b/c*sqrt(r.*(r+2*g))).*(1+sqrt(r./(r+2*g)))-1)-...
    sqrt(2*b./a(i))+sqrt(pi*b./(8*a(i).*(sqrt(r.*(r+2*g))/c))).*...
    (2*(1+sqrt(r./(r+2*g))).*cosh(sqrt(r.*(r+2*g))/c)+...
    (1+sqrt(r./(r+2*g))).*exp(sqrt(r.*(r+2*g))/c).*erf(sqrt(sqrt(r.*(r+2*g))/c))-...
    (1+sqrt(r./(r+2*g))).*exp(-sqrt(r.*(r+2*g))/c).*erfi(sqrt(sqrt(r.*(r+2*g))/c))+...
    2*exp(-sqrt(r.*(r+2*g))/c).*(erfi(sqrt(sqrt(r.*(r+2*g))/c))-1));
rmin(i)=fminsearch(fun,0);
min(i)=fun(rmin(i));

end

figure(1)
semilogx(a,rmin,'-','color','r','Linewidth',2);
xlabel('$a$','interpreter','latex','fontsize',22);
ylabel('$r^*$','interpreter','latex','fontsize',22);
set(gca,'position',pos);
toc