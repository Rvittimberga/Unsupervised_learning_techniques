function clusters = kMeans_clustering(U, X, n)
    %We assing to each cluster the points in the original dataset
    %corresponding to it
    clusters = cell(1,n);

    %Each row of U belongs to a cluster
    %Its cluster index is stored in indexes
    indexes = kmeans(U,n);


    %We used the cell array to keep track of the cluster index when
    %we put them from the dataseta to the cell array
    for i = 1:n
        clusters{i} = X(indexes==i, :);
    end

end
