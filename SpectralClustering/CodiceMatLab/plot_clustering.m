function plot_clustering(clusters, k,plot_title)
    figure;
    hold on;
    colors = lines(k); % Generate k distinct colors

    for i = 1:k
        cluster_data = clusters{i};
        if size(cluster_data, 2) == 2
            % Plot in 2D if the cluster data has 2 columns
            scatter(cluster_data(:, 1), cluster_data(:, 2), 50, colors(i, :), 'x');
        elseif size(cluster_data, 2) == 3
            % Plot in 3D if the cluster data has 3 columns
            scatter3(cluster_data(:, 1), cluster_data(:, 2), cluster_data(:, 3), 50, colors(i, :), 'x');
        else
            warning('Cluster %d has an unsupported number of dimensions (%d columns).', i, size(cluster_data, 2));
        end
    end

    hold off;

    % Add title and grid
    title(plot_title);
    if size(cluster_data, 2) == 3
        view(3); % Set 3D view if any cluster is plotted in 3D
    end
    grid on;
end
