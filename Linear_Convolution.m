clc
clear
x1 = [21 42 41];
x2 = [1 0 4 -2 8];

N1 = length(x1)
N2 = length(x2)
N3 = N1+N2-1;
%Appending Zeros
x1 = [x1 zeros(1, N3-N1)];
x2 = [x2 zeros(1, N3-N2)];

%Circular Matrix
c=x2';
b=x2;
for n= 1:1:N3-1
  b=[b(N3) b(1:N3-1)];
  %pause()
  c=[c b'];
end
c

%Circular Convolution
y = c * x1'
