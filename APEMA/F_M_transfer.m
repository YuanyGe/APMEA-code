function TR_offspring = F_M_transfer(offspring_i,C,numofuser,num_TR,Ratings,k,Topic,item_map,crossrate,mutationrate,TrainData,choose_population,numofitem,popsize,item_sim,T,unknow,CLU,FrontValue_1,CrowdDistance_1)
%{
    参数说明：
    C: 表示聚类  一个聚类里的用户id
    num_TR: 表示要转移的种群个体数目
    choose_population: 主任务中抽出的个体 用于和之后的个体进行拼接  popsize/2,1  cell
%}
    % 个体长度调整  辅助任务转主任务
    TR_offspring1 = F_M_change(offspring_i,C,numofuser,k,T,unknow,item_map,item_sim,popsize,Ratings); % 已经调整过的个体（通过复制，替换）

    % 选择精英个体
    P_objectValue = CalObj(numofuser,CLU,TR_offspring1,Ratings,k,Topic);

    [Frontvalue,MaxFront] = Nsort(P_objectValue,num_TR); % Frontvalue是一个向量 表示每一个个体的非支配解排序情况 也就是存储的每一个解的支配号

    CrowdDistance = F_distance(P_objectValue,Frontvalue);  % 这里CrowDistance是一个[1 * 个体数目]的矩阵
    Next = zeros(1,num_TR);

    NoN = numel(Frontvalue,Frontvalue < MaxFront); % 是一个数字 表示小于最大支配号的个体数目
    Next(1:NoN) = find(Frontvalue < MaxFront);
    Last = find(Frontvalue == MaxFront);
    
    [~,Rank] = sort(CrowdDistance(Last),'descend');
    Next(NoN+1:num_TR) = Last(Rank(1:num_TR - NoN));
    TR_offspring_i = TR_offspring1(Next);

    Frontvalue = Frontvalue(Next);
    CrowdDistance = CrowdDistance(Next);


%     class(TR_offspring_i) 
%     size(TR_offspring_i)
%     class(choose_population)
%     size(choose_population)
%     disp(size(TR_offspring_i{1}))
%     disp(size(choose_population{1}))
    
    TR_offspring = CR_MU_transfer(TR_offspring_i,choose_population,num_TR,crossrate,k,TrainData,mutationrate,numofuser,numofitem,CLU,Frontvalue,CrowdDistance,FrontValue_1,CrowdDistance_1);
end