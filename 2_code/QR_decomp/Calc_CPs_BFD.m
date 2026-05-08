cd 'C:\Users\mikec\matlab saves\CP_model_project\QR_decomp_96g_incl_no_pen'
load genesall
for i = 1: length (genesall)
    name = convertStringsToChars (genesall (i,1));
    no = num2str (i);
    folder = [no, '_', name];
    cd (folder)
    load output.mat
    bfddiff = [];
    for j = 1: (length (bs_output)-1)
        bfddiff (j,1) = bs_output (j, 2) - bs_output (j+1,2);
    end