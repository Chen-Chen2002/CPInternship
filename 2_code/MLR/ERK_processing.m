%% ERK dataset TFs
load ('C:\Users\mikec\matlab saves\CP_model_project\paper_main\4_processed_data\uhl_main\uhl_main.mat');
TFs = transpose (["ARID3B", "TFB2M", "EGR2", "FOSL1", "NR4A1", "FOS", "JUNB", "ZFP36", "FOSB", "FOSL2", "EGR4", "BHLHE40", ...
    "TCF7", "EGR1",  "EGR3", "KLF10", "ELF4"]);

% find index of these TFs
[~, idxTF] = ismember (TFs, out_opt(:,1));

cluster_TF = uhl_cluster (idxTF);
out_TF = out_opt(idxTF,:);
drawDensityIntCPs(out_TF, uhl_hrs, 1, 0.2, '6_results\uhl_main', 'Density_TFs')

[SRG_cluster] = findCluster ('SRG', out_TF, cluster_TF);
drawDensityIntCPs(SRG_cluster, uhl_hrs, 1, 0.2, '6_results\uhl_main', 'clusterSRG_TF');
[IEG_cluster] = findCluster ('IEG', out_TF, cluster_TF);
drawDensityIntCPs(IEG_cluster, uhl_hrs, 1, 0.2, '6_results\uhl_main', 'clusterIEG_TF');
[DEG_cluster] = findCluster ('DEG', out_TF, cluster_TF);
drawDensityIntCPs(DEG_cluster, uhl_hrs, 1, 0.2, '6_results\uhl_main', 'clusterDEG_TF');

[genes_state_1_IEG] = genesForGOTerm ([0 1], '1', IEG_cluster, '6_results\ERK_main');
[genes_state_2_IEG] = genesForGOTerm ([1 3], '2', IEG_cluster, '6_results\ERK_main');
[genes_state_3_IEG] = genesForGOTerm ([3 5], '3', IEG_cluster, '6_results\ERK_main');
[genes_state_4_IEG] = genesForGOTerm ([5 11], '4', IEG_cluster, '6_results\ERK_main');

[genes_state_1_SRG] = genesForGOTerm ([0 1], '1', SRG_cluster, '6_results\ERK_main');
[genes_state_2_SRG] = genesForGOTerm ([1 3], '2', SRG_cluster, '6_results\ERK_main');
[genes_state_3_SRG] = genesForGOTerm ([3 5], '3', SRG_cluster, '6_results\ERK_main');
[genes_state_4_SRG] = genesForGOTerm ([5 11], '4', SRG_cluster, '6_results\ERK_main');

[genes_state_1_DEG] = genesForGOTerm ([0 1], '1', DEG_cluster, '6_results\ERK_main');
[genes_state_2_DEG] = genesForGOTerm ([1 3], '2', DEG_cluster, '6_results\ERK_main');
[genes_state_3_DEG] = genesForGOTerm ([3 5], '3', DEG_cluster, '6_results\ERK_main');
[genes_state_4_DEG] = genesForGOTerm ([5 11], '4', DEG_cluster, '6_results\ERK_main');