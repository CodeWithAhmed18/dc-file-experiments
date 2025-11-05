% Down Sampling
clc
clear
%x=[1,2,3,4,5,6,7,8,9,8,7,6,5,4,3,2,1, 1,2,3,4,5,6,7,8,9,8,7,6,5,4,3,2,1, 1,2,3,4,5,6,7,8,9,8,7,6,5,4,3,2,1]
[x1, Fs] = audioread('Tauba_2.wav');
x = x1(:, 1)';
N=length(x);
for n=1:1:N/2
  y(n) = x(2*n);
end
y;
figure(1), stem(x)
figure(2), stem(y)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%Up Sampling
N1 = length(y);
for n=2:2:N1*2
  z(n) = y(n/2);
end
z;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%Avg. Up Sampling
z1=z;
N2 = length(z)
figure(3), stem(z)
for n=3:2:N2
  z1(n) = (z(n-1)+z(n+1))/2;
end
z1;
figure(4), stem(z1)

audiowrite('Ramkrushna_down.wav', y, Fs)
audiowrite('Ramkrushna_up.wav', z, Fs)
audiowrite('Ramkrushna_avg_up.wav', z1, Fs)
