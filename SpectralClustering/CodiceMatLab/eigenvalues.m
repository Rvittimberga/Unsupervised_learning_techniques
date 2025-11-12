function [eig_vectors, eig_values_vector] = eigenvalues(L, k)
    % Inverse Power Method and the Deflation Method implemented later

    [eig_vectors, eig_values_matrix] = eigs(L,k,0);

    %Eigs already returns sorted eigenvectors on matrix diagonal
    eig_values_vector = diag(eig_values_matrix);

end 