function min_dist_sq = min_dist_sq_pt_to_mtx(eval_point, P)
    %eval_point is a point in 2d, e.g. [0 1]
    %P is an array of points in 2d 
    sq_dist_all = [];
    for i = 1:height(P)
        P_point_x = P(i,1);
        P_point_y = P(i,2);
        
        sq_dist = (P_point_x - eval_point(1))^2 + (P_point_y - eval_point(2))^2;
        sq_dist_all = [sq_dist_all,sq_dist];
    end
    min_dist_sq = min(sq_dist_all);
end

