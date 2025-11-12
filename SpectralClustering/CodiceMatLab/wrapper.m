function [autovalori] = wrapper(Lc, n_eigs_toprint)
    autovalori = zeros(n_eigs_toprint, 1);
    
    for i=1:n_eigs_toprint
        [autovalore, autovettore] = inverse_power_method(Lc, 1000,1e-4);
        autovalori(i) = autovalore;
        Lc = deflation(Lc, autovettore);    
    end

end