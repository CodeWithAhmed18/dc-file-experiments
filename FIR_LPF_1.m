clc
clear all

# Impulse Response
M=111;
shift=(M-1)/2;
for n=0:1:M-1
  hds(n+1)=sin(0.825*pi*(n-shift))/(pi*(n-shift));
end
hds(shift+1)=0.825;
figure(1)
plot(hds)

#################################################################################

#Rectangular Window
for n=0:1:M-1
  wr(n+1) = 1;
end

#################################################################################

##Multiply Impulse response with rectangular window
h=hds.*wr;
figure(2)
plot(h)

freqz(h,1,M,8000)

