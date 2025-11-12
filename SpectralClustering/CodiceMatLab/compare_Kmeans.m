function compare_Kmeans(X, k)
    
    idx_kmeans = kmeans(X, k);

    if size(X, 2) == 2
        
        figure;
        scatter(X(:, 1), X(:, 2), 50, idx_kmeans, 'x');
        title('k-means Clustering on Original Data (2D)');
    elseif size(X, 2) == 3
        
        figure;
        scatter3(X(:, 1), X(:, 2), X(:, 3), 50, idx_kmeans, 'x');
        title('k-means Clustering on Original Data (3D)');
        xlabel('X1');
        ylabel('X2');
        zlabel('X3');
        grid on;
    else
        error('Input data must have 2 or 3 dimensions.');
    end
end
