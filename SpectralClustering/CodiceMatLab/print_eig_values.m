function print_eig_values(v,k, name)
    
    figure;
    plot(1:k, v(1:k), '-o');
    xlabel('Index');
    ylabel('Value');
    title(['First ', num2str(k), ' Components of the Vector', name]);
    grid on;

end