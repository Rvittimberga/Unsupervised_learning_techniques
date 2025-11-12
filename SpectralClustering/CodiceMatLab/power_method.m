function mk = power_method(A,v0,maxIter,reltol)


    vk = v0 / norm(v0);
    k = 0; 
    v_tilde = A * vk; 
    mk_i = vk' * v_tilde;
    vk=v_tilde/norm(v_tilde);
    mk(1)=1/mk_i;
    mk_n=100000000000;


    % Perform iterations
    while k < maxIter && norm(mk_n-mk_i) > reltol * abs(mk_n) %norm(vtilde-mk)
  
        v_tilde = A * vk; 
        mk_i = mk_n;
        vk = v_tilde / norm(v_tilde);
        mk_n=vk'*v_tilde;
        k = k + 1;
    end
    
    
    mk = mk_n;

end