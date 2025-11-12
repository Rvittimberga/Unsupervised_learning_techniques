function [D, L]= degree_laplacian(W)

    %The degree matrix is made the row-wise sum of B on its diagonal 
    %N.B. non serve la connectivity matrix ma devo sommare i pesi
    D = diag(sum(W,2));

    %Laplacian (theory)
    L = D - W;
 
end