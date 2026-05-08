%tau as progress of curve

data = [0,0 ; 5, 3; 10, 4; 15, 14; 20, 6];
dist = [];
dist2 = [];
distp = [];
for i = 2:length (data);
    dist (i-1,:) = sqrt ((data (i,1)-data(i-1,1))^2+(data(i,2)-data(i-1,2))^2);
end
for i = 2:length (dist);
    dist2 (1,1) = dist (1,1);
    dist2 (i,1) = dist (i,1) + dist2 (i-1,1);
end
s = sum (dist);
distp = dist2 / s;
tau = transpose (distp ((1:length (distp)-1), 1));
tau = cat (2, 0.0001, tau);
tau = cat (2, tau, 0.9999);

data2 = data (:,1);
data3 = data (:,2);

m1 = 3
M = TNBDBVR (tau, m1);
[Q,C] = TNQR (M);
Qt = transpose (Q);
d = Qt * data2;
d1 = d (1:m1,:);
C = C (1:m1, 1:m1);
c2 (:,1) = TNSolve (C, d1);

d = Qt * data3;
d1 = d (1:m1,:);
C = C (1:m1, 1:m1);
c2 (:,2) = TNSolve (C, d1);

n = m1;
n1 = n-1;

% calculate the binomial coefficient (x!/(y!(x-y)!))
for bi = 0:1:n1
    binomial_coefficient(bi+1) = factorial(n1)/(factorial(bi)*factorial(n1-bi));
end

basis = [];
UB = [];
for ta = 0:0.01:1
    for bk = 1:n
        UB(bk) = binomial_coefficient(bk)*((1-ta)^(n-bk))*(ta^(bk-1));
    end
    basis = cat(1,basis,UB);
end
P_plot = basis * c2;
gcf = figure;
plot (P_plot (:,1), P_plot (:,2));
xt = data (:,1);
yt = data (:,2);
hold on
scatter (xt,yt)