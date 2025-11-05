%Aliasing
clc
clear
A=12
F1 = 10; %units in Hz
F2 = 15;
F3 = 50;
F4 = 95;
F5 = 12010;
Fs = 40; %units in Hz
for n = 1:1:60
  x1(n) = A*cos(2*pi*F1*n/Fs);
  x2(n) = A*cos(2*pi*F2*n/Fs);
  x3(n) = A*cos(2*pi*F3*n/Fs);
  x4(n) = A*cos(2*pi*F4*n/Fs);
  x5(n) = A*cos(2*pi*F5*n/Fs);
end
%figure(1),stem(x1)
%figure(2),stem(x2)
%figure(3),stem(x3)
%figure(4),stem(x4)
%figure(5),stem(x5)

subplot(5,1,1), stem(x1)
subplot(5,1,2), stem(x2)
subplot(5,1,3), stem(x3)
subplot(5,1,4), stem(x4)
subplot(5,1,5), stem(x5)

