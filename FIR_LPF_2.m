clc
clear all

# Impulse Response
M=601;
shift=(M-1)/2;
for n=0:1:M-1
  hds(n+1)=sin(0.4*pi*(n-shift))/(pi*(n-shift));
end
hds(shift+1)=0.4;
figure(1)
plot(hds)

#################################################################################

#Hanning Window
for n=0:1:M-1
  wh(n+1) = 0.5 - 0.5*cos((2*pi*n)/(M-1));
end

#################################################################################

##Multiply Impulse response with rectangular window
h=hds.*wh;
figure(2)
plot(h)

freqz(h,1,M,20000)

