% DFT
clc
clear
x = [1,2,4,8,3,5,7,-10, -20, -15, -5, 9,10,14,15,21,16, 19, -2, -4, -6, -8]
N = length(x)
for n=0:1:N-1
  for k=0:1:N-1
    W(n+1,k+1) = exp(-j*2*pi*n*k/N);
  endfor
end
W;
X= W*x'
Xmag = abs(X)
subplot(2,1,1), stem(x), xlabel('n'), ylabel('x(n)'), title('Input Signal')
subplot(2,1,2), stem(Xmag), xlabel('K'), ylabel('|X(K)|'), title('Magnitude Spectrum')
