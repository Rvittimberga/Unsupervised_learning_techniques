function [matrix,clusters] = load_print_dataset(filename, name)
    % Load the dataset from the file
    loaded_data = load(filename);
    
    %In the 2D files the dataset is called X, in the Wheat-Seeds in called
    %data
    if isfield(loaded_data, 'X')
        X = loaded_data.X;
        if size(X,2)==3
            clusters=X(:,3);
        end
        matrix = X(:, 1:2);
        plot_data = X(:, 1:2);

    elseif isfield(loaded_data, 'data')
        X = loaded_data.data; % Use 'data' if 'X' is not present
        matrix = X(:, 1:end-1);
        plot_data = X(:, 1:end-1);
        clusters=X(:,end);


    else
        error('The file does not contain variables "X" or "data".');
    end

    % Plot the data
    figure;
    if size(plot_data, 2) == 2
        % Plot in 2D
        plot(plot_data(:, 1), plot_data(:, 2), 'x');
            % Set title and grid
        title(name);
        grid on;
    elseif size(plot_data, 2) >= 7
        % Plot the first 3 columns (1, 2, 3) in one figure
        figure;
        scatter3(plot_data(:, 1), plot_data(:, 2), plot_data(:, 3),'x');
        title([name, ' (Columns 1, 2, 3)']);
        xlabel('X1');
        ylabel('X2');
        zlabel('X3');
        grid on;
        
        % Plot the columns 5, 6, 7 in another figure
        figure;
        scatter3(plot_data(:, 5), plot_data(:, 6), plot_data(:, 7),'x');
        title([name, ' (Columns 5, 6, 7)']);
        xlabel('X5');
        ylabel('X6');
        zlabel('X7');
        grid on;
    end

    % Set title and grid
    title(name);
    grid on;
end
