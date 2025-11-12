function result = adj_mtrx_builder(X, k, sigma, db_name)
    n = size(X, 1);
    W_sparse = sparse(n, n);

    %Computing distance matrix (euclidean)
    distance_matrix = squareform(pdist(X)); 

    %I order the distances row-wise, retaining the indexes to than build W
    [sortedDistances, indices] = sort(distance_matrix, 2);
    kNN_indices = indices(:, 2:k+1); % I exclude the first column (it's the element itself)

    % Build sparse similarity graph
    for i = 1:n
        neighbors = kNN_indices(i, :);
        W_sparse(i, neighbors) = exp(-sortedDistances(i, 2:k+1).^2 / (2 * sigma^2));
    end

    % I Impose symmetry
    W_sparse = max(W_sparse, W_sparse');
    
    result = W_sparse;
    
    %Plotting
    figure;
    spy(W_sparse);
    title(['Adjacency matrix for ', db_name, ' dataset']);
    grid on;

end