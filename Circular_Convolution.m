clc
clear
x1 = [1 4 2 3];
x2 = [5 6];

N1 = length(x1)
N2 = length(x2)

%Appending Zeros
if N1 < N2
  x1 = [x1 zeros(1, N2-N1)];
else
  x2 = [x2 zeros(1, N1-N2)];
endif
x1
x2

%Circular Matrix
N2 = length(x2)
c=x2';
b=x2;
for n= 1:1:N2-1
  b=[b(N2) b(1:N2-1)];
  %pause()
  c=[c b'];
end
c

%Circular Convolution
y = c * x1'
