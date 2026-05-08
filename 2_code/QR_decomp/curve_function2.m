function [x,y] = curve_function2 (coefficients)
tau = linspace (0,1,100);
n = length (coefficients)-1;
B = bernstein_basis(n, tau);
x = zeros (size(tau));
y = zeros (size(tau));
coefficientsx = coefficients (:,1);
coefficientsy = coefficients (:,2);
for i = 0:n
    x = x + coefficientsx (i+1) * B (i+1,:);
    y = y + coefficientsy (i+1) * B (i+1,:);
end
end