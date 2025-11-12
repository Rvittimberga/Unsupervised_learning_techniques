function An = shifting_method(A,v,lambda_max) 

    v=v/norm(v);
    An=A+2*lambda_max*v*v'; %because it needs to be bigger than the biggest lambda

end