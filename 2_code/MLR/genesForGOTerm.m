function [genes] = genesForGOTerm(statelimit,gene_state_no, out_opt, path)
%GENESFORGOTERM Summary of this function goes here
%   statelimit in [ ] 

%filter out the genes for which it could find an optimal amount of CPs
empty = cellfun (@isempty, out_opt (:,2));
idx = find (empty);
out_opt2 = out_opt;
out_opt2 (idx,:) = [];

for i = 1:height (out_opt2)
    geneIS = cell2mat(out_opt(i,3));
    if ~isempty (geneIS)
        geneIS = geneIS(2,1);
        if geneIS > statelimit (1,1) && geneIS < statelimit (1,2);
            list (i,:) = 1;
        else
            list (i,:) = 0;
        end
    else
        list (i,:) = 0;
    end
end
idxlist = find (list == 0);
out_opt2 (idxlist,:) = [];
genes = out_opt2 (:,1);

if exist('path', 'var') 
    %make directory
    currentPath = pwd;
    if ~isfolder(path)
        mkdir(path)
    end
    cd (path)
    
    name = ['genes_GO_term_analysis_state_', gene_state_no];
    writecell (genes, name)
    cd (currentPath)
end
end 

