clc
clear all

# Impulse Response
M=401;
shift=(M-1)/2;
for n=0:1:M-1
  hds(n+1)=(sin(0.317*pi*(n-shift))/(pi*(n-shift)))-(sin(0.226*pi*(n-shift))/(pi*(n-shift)));
end
hds(shift+1)=0.09;
figure(1)
plot(hds)

#################################################################################

#Hamming Window
for n=0:1:M-1
  whm(n+1) = 0.54-0.46*cos((2*pi*n)/(M-1));
end

#################################################################################

##Multiply Impulse response with rectangular window
h=hds.*whm;
figure(2)
plot(h)

freqz(h,1,M,44100)

