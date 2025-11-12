function boolean = cluster_checker(clusters, X, cell_array)

    boolean = false;

    indexes{1} = find(clusters == 1);
    indexes{2} = find(clusters == 2);
    indexes{3} = find(clusters == 3);


    perms_list = perms(1:3);


    for i = 1:size(perms_list, 1)

        if isequal(cell_array{1}, X(indexes{perms_list(i, 1)}, :)) && ...
           isequal(cell_array{2}, X(indexes{perms_list(i, 2)}, :)) && ...
           isequal(cell_array{3}, X(indexes{perms_list(i, 3)}, :))
            boolean = true;
            return;
        end
    end
end
