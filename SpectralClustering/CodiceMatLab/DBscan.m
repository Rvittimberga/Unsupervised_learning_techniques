function clusters = DBscan(X,epsilon,minpoints,n)

    clusters= cell(1,n);

    indexes=dbscan(X,epsilon,minpoints);

    for i=1:n
        clusters{i}=X(indexes==i,:);
    end


end
