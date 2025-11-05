clc
clear
[x1, Fs] = audioread('Tauba_Noise2.wav');
x = x1(:,1)';
figure(1), plot(x)

##################################################################
X = abs(fft(x));
figure(2), stem(X)

# Noise = 1KHz
# Impulse Response
M=501;
shift=(M-1)/2;
for n=0:1:M-1
  hds(n+1)=sin(0.2375*pi*(n-shift))/(pi*(n-shift));
end
hds(shift+1)=0.2375;
figure(3)
plot(hds)

#################################################################################

#Rectangular Window
for n=0:1:M-1
  wr(n+1) = 1;
end

#################################################################################

##Multiply Impulse response with rectangular window
h=hds.*wr;
figure(4)
plot(h)

freqz(h,1,M,Fs)

# Filter implementation
y=conv(x,h);
Y=abs(fft(y));
figure(5), stem(Y)

audiowrite('NoiseRemoval.wav',y,Fs)


