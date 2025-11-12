clear all
clc

%Parameters
k_vector = [10, 20, 40];
sigma = 1.0;
n_eigs_toprint = 20;

%I load the matrix and print them
Xc = load_print_dataset("Circle.mat", "Circle dataset");
[Xs,clusters_spiral] = load_print_dataset("Spiral.mat", "Spiral dataset");

%I print and return the adjacency matrix for a given knn
Wc = adj_mtrx_builder(Xc, k_vector(3), sigma, "Circle");
Ws = adj_mtrx_builder(Xs, k_vector(3), sigma, "Spiral");

%We build the Degree and Laplacian Matrix
[Dc, Lc] = degree_laplacian(Wc);
[Ds, Ls] = degree_laplacian(Ws);

%We calculate the number of connected components as the number of Laplacian
%matrix eigenvalues equal to 0
[eig_vect_C, eig_val_C] = eigenvalues(Lc, n_eigs_toprint);
[eig_vect_S, eig_val_S] = eigenvalues(Ls, n_eigs_toprint);

%We preferred a graphical analysis to better handle the various cases
print_eig_values(eig_val_C, n_eigs_toprint, "Circle");
if eig_val_C(3)<0.1
    connected_comp_C = 3;
else
    connected_comp_C = 2;
end
fprintf('Number of connected components of the similarity graph of the Circle dataset is: %d\n', connected_comp_C);

print_eig_values(eig_val_S, n_eigs_toprint, "Spiral");
connected_comp_S = 3;
fprintf('Number of connected components of the similarity graph of the Spiral dataset is: %d\n', connected_comp_S);

%Clustering
Uc = Ubuild(connected_comp_C, eig_vect_C);
Us = Ubuild(connected_comp_S, eig_vect_S);

A_c = kMeans_clustering(Uc, Xc, connected_comp_C);
plot_clustering(A_c, connected_comp_C, 'Circle spectral clustering ');

%Having the actual clusters for the spiral file, we check if our clustering
%worked
A_s = kMeans_clustering(Us, Xs, connected_comp_S);
check=cluster_checker(clusters_spiral,Xs,A_s);

if check==false
    fprintf('Clustering failed \n')
else
    plot_clustering(A_s, connected_comp_S, 'Spiral spectral clustering');
end


%We compare the results with the kmeans method on the original data
compare_Kmeans(Xc, connected_comp_C);
compare_Kmeans(Xs, connected_comp_S);

%We alse compare them with DBscan clustering
A_db_c = DBscan(Xc,0.8,3, connected_comp_C);
plot_clustering(A_db_c, connected_comp_C, 'Circle DBSCAN clustering');

A_db_s = DBscan(Xs,1.2,3, connected_comp_S);
plot_clustering(A_db_s, connected_comp_S, 'Spiral DBSCAN clustering');



%Optional 1
%3D dataset
%Loaded the matrix and printed it

ZZ = load_print_dataset("seeds.mat", "Wheat-Seeds dataset");
Xw_1=ZZ(:,1:3);
Xw_2=ZZ(:,5:7);

%testing spectral clustering on new dataset
%I print and return the adjacency matrix for a given knn
Ww_1 = adj_mtrx_builder(Xw_1, k_vector(3), sigma, "Wheat-Seeds");
Ww_2 = adj_mtrx_builder(Xw_2, k_vector(3), sigma, "Wheat-Seeds");

%We build the Degree and Laplacian Matrix
[Dw_1, Lw_1] = degree_laplacian(Ww_1);
[Dw_2, Lw_2] = degree_laplacian(Ww_2);


%We calculate the number of connected components as the number of Laplacian
%matrix eigenvalues equal to 0
[eig_vect_W_1, eig_val_W_1] = eigenvalues(Lw_1, n_eigs_toprint);
[eig_vect_W_2, eig_val_W_2] = eigenvalues(Lw_2, n_eigs_toprint);

%We preferred a graphical analysis to better handle the various cases
print_eig_values(eig_val_W_1, n_eigs_toprint, "Wheat-Seeds-1");
connected_comp_W_1 = 3;
fprintf('Number of connected components of the similarity graph of the Wheat-Seeds-1 dataset is: %d\n', connected_comp_W_1);

print_eig_values(eig_val_W_2, n_eigs_toprint, "Wheat-Seeds-2");
connected_comp_W_2 = 3;
fprintf('Number of connected components of the similarity graph of the Wheat-Seeds-2 dataset is: %d\n', connected_comp_W_2);

%Clustering
Uw_1 = Ubuild(connected_comp_W_1, eig_vect_W_1);
Uw_2 = Ubuild(connected_comp_W_2, eig_vect_W_2);

A_w_1 = kMeans_clustering(Uw_1, Xw_1, connected_comp_W_1);
plot_clustering(A_w_1, connected_comp_W_1,'Wheat-seeds-1 Spectral clustering');

A_w_2 = kMeans_clustering(Uw_2, Xw_2, connected_comp_W_2);
plot_clustering(A_w_2, connected_comp_W_2,'Wheat-seeds-1 Spectral clustering');

%We compare the results with the kmeans method on the original data
compare_Kmeans(Xw_1, connected_comp_W_1);
compare_Kmeans(Xw_2, connected_comp_W_2);

A_db_ws_1 = DBscan(Xw_1,0.6,25, connected_comp_W_1);
plot_clustering(A_db_ws_1, connected_comp_W_1,'Wheat-Seeds-1 DBSCAN');

A_db_ws_2 = DBscan(Xw_2,0.3,3, connected_comp_W_2);
plot_clustering(A_db_ws_2, connected_comp_W_2,'Wheat-Seeds-2 DBSCAN');


%Optional 2
Lsym_c=Lsym_computer(Lc,Dc);
Lsym_s=Lsym_computer(Ls,Ds);
Lsym_w=Lsym_computer(Lw_1,Dw_1);

%We calculate the number of connected components as the number of Laplacian
%matrix eigenvalues equal to 0
%but this time with Lsym

[eig_vect_Cs, eig_val_Cs] = eigenvalues(Lsym_c, n_eigs_toprint);
[eig_vect_Ss, eig_val_Ss] = eigenvalues(Lsym_s, n_eigs_toprint);
[eig_vect_Ws, eig_val_Ws] = eigenvalues(Lsym_w, n_eigs_toprint);

%We preferred a graphical analysis to better handle the various cases
print_eig_values(eig_val_Cs, n_eigs_toprint, "Circle");
connected_comp_Cs = 3;
fprintf('Number of connected components of the similarity graph of the Circle dataset is: %d\n', connected_comp_Cs);

print_eig_values(eig_val_Ss, n_eigs_toprint, "Spiral");
connected_comp_Ss = 3;
fprintf('Number of connected components of the similarity graph of the Spiral dataset is: %d\n', connected_comp_Ss);

print_eig_values(eig_val_Ws, n_eigs_toprint, "Seeds");
connected_comp_Ws = 3;
fprintf('Number of connected components of the similarity graph of the Wheat-Seeds dataset is: %d\n', connected_comp_Ws);

%Clustering
Uc_s = Ubuild(connected_comp_Cs, eig_vect_Cs);
Us_s = Ubuild(connected_comp_Ss, eig_vect_Ss);
Uw_s = Ubuild(connected_comp_Ws, eig_vect_Ws);

random_seed=rng(42);
A_cs = kMeans_clustering(Uc_s, Xc, connected_comp_Cs);
plot_clustering(A_cs, connected_comp_Cs,'Lsym circle clustering');

A_ss = kMeans_clustering(Us_s, Xs, connected_comp_Ss);
plot_clustering(A_ss, connected_comp_Ss,'Lsym spiral clustering');

A_ws = kMeans_clustering(Uw_s, Xw_1, connected_comp_Ws);
plot_clustering(A_ws, connected_comp_Ws, 'Lsym Wheat-seeds clustering');


%Optional 3
eig_val_defl_C = wrapper(Lc, n_eigs_toprint);
eig_val_defl_S = wrapper(Ls, n_eigs_toprint);
print_eig_values(eig_val_defl_C, n_eigs_toprint, "Circle Deflation");
print_eig_values(eig_val_defl_S, n_eigs_toprint, "Spiral Deflation");

