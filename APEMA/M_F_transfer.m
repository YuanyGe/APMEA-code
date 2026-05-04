function TR_offspring_i = M_F_transfer(offspring,num_TR,popsize,search_space,center,item_map1,item_sim,T,Topic,k,Ratings,C,choose_population,crossrate,mutationrate,TrainData,numofitem,FrontValue_2,CrowdDistance_2)
%{
    
%}
    new_offspring = M_F_change_pinlv(offspring,C,T,k,num_TR,search_space,center,item_sim);

    % 选择精英个体出来
    P_objectValue = CalObj(T - 1,center,new_offspring,Ratings,k,Topic);
    [FrontValue,MaxFront] = Nsort(P_objectValue,num_TR);
    CrowDdistance = F_distance(P_objectValue,FrontValue);

    Next = zeros(1,num_TR);
    NoN = numel(FrontValue,FrontValue < MaxFront);
    Next(1:NoN) = find(FrontValue < MaxFront);

    Last = find(FrontValue == MaxFront);
    [~,Rank] = sort(CrowDdistance(Last),'descend');
    Next(NoN + 1:num_TR) = Last(Rank(1:num_TR - NoN));

    TR_offspring_i = new_offspring(Next);
    num = size(TR_offspring_i{1},1);

    Frontvalue = FrontValue(Next);
    CrowdDistance = CrowDdistance(Next);

    TR_offspring_i = CR_MU_transfer(TR_offspring_i,choose_population,num_TR,crossrate,k,TrainData,mutationrate,num,numofitem,C,Frontvalue,CrowdDistance,FrontValue_2,CrowdDistance_2);
        
end