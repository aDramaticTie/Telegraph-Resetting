tic
c=1;
t=3;
g=1;
r=1;
N=3000;
x=linspace(-c*t+1e-8,c*t-1e-8,N);
fun = @(z) 0.5*exp(-(r+g)*t)*g/c*(besseli(0,g/c*sqrt(c^2*t^2-z.^2))+...
    g*t*besseli(1,g/c*sqrt(c^2*t^2-z.^2))./(g/c*sqrt(c^2*t^2-z.^2)));
y1=fun(x);
y2=zeros(1,N);
for i=1:N
    z=x(i);
    funt = @(tt) 0.5*exp(-(r+g)*tt)*g/c.*(besseli(0,g/c*sqrt(c^2*tt.^2-z^2))+...
    g*tt.*besseli(1,g/c*sqrt(c^2*tt.^2-z^2))./(g/c*sqrt(c^2*tt.^2-z^2)));
    y2(i)=r*integral(funt,abs(z)/c,t);
end
y=y1+y2+r/(2*c)*exp(-(g+r)/c*abs(x));
yth=sqrt(r*(r+2*g))/2*exp(-abs(x)*sqrt(r*(r+2*g))/c);
figure(1)
semilogy(x,y,'-','Linewidth',2,'color','b'); hold on;
semilogy(x,yth,'--k','Linewidth',2);
toc