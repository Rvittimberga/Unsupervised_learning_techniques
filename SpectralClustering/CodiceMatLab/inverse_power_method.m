function [mk,vk] = inverse_power_method(A,maxIter,reltol)

    v0=[ones(size(A,1)-1,1);0];

    vk = v0 / norm(v0);
    k = 0; 
    v_tilde = A \ vk; 
    mk_i = vk' * v_tilde;
    vk=v_tilde/norm(v_tilde);
    mk_n=100000000000;
        
        % Perform iterations
    while k < maxIter && norm(mk_n-mk_i) > reltol * abs(mk_n) %norm(vtilde-mk)
  
        v_tilde = A \ vk; 
        mk_i = mk_n;
        vk = v_tilde / norm(v_tilde);
        mk_n=vk'*v_tilde;
        k = k + 1;
    end
    
    
    mk = 1/mk_n;

    
end