function X = deflation(A, eigvect)
    n = size(A,1);
    e = zeros(n,1);
    e(1) = 1;
    v = eigvect + e;
    P = eye(n) - 2*((v*v')/norm(v,2));
    B = P*A*P;
    X = B(2:end, 2:end);
end