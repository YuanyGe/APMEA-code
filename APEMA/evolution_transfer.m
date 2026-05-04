function [ParetoSolution,ParetoValue,ParetoSolution_i,ParetoValue_i,suc1,suc2,FrontValueGen] = evolution_transfer(Ratings,Topic,Generations,num,popsize,crossrate,population,population_i,mutationrate,TrainData,k,numofitem,CLU,item_map,item_sim,center,C,search_space,T,num_TR,item_map1,unknow,jj)

%{
    参数说明:

    Generations: 总迭代次数
    population:
    population_i:
%}

    G = 10;
    mutationrate2 = 0.1; % 辅助任务变异率
    num_search = length(search_space{1}); % 辅助种群搜索空间长度  同一长度
    num_src = round(Generations / G); % 最大知识迁移次数
    num_TR_1 = popsize / 2; % 辅助任务向主任务转移的个体数目
    num_TR_2 = popsize / 2; % 主任务向辅助任务转移到个体数目
    suc1 = zeros(num_src,1);% 辅助任务向主任务转移成功率
    suc2 = zeros(num_src,1);% 主任务向辅助任务转移成功率

    FrontValue_main = zeros(1,num);
    FrontValue_Fz = zeros(1,T - 1);

    CrowdDistance_main = zeros(1,num);
    CrowdDistance_Fz = zeros(1,T - 1);

    % 动态维护 主任务个体  P_objectValue FrontValue Distance 
    P_objectValue_main = CalObj(num,CLU,population,Ratings,k,Topic);
    [FrontValue_main,~] = Nsort(P_objectValue_main,popsize);
    CrowdDistance_main = F_distance(P_objectValue_main,FrontValue_main);

    % 动态维护 辅助任务个体  P_objectValue FrontValue Distance 
    P_objectValue_Fz = CalObj(T - 1,center,population_i,Ratings,k,Topic);
    [FrontValue_Fz,~] = Nsort(P_objectValue_Fz,popsize);
    CrowdDistance_Fz = F_distance(P_objectValue_Fz,FrontValue_Fz);

    loVarStd = std(FrontValue_main);  % 主任务 标准
    loVarStd_i = std(FrontValue_Fz); % 辅助任务 标准

    % 记录一下再进化过程中，每次主种群产生解的非支配解排序等级变化情况
    FrontValueGen = cell(Generations,1);
    
    TR_id = 0; % 统计转移总次数

    for gen = 1:Generations
        gen
        
        % FrontValueGen{gen} = FrontValue_main;  % ！！！！！！！！~~~~~~~~~~~~~~~~~~~~~！！！！！！！！！！

        if mod(gen,G) == 0
            TR_id = TR_id + 1; % 转移次数递增
            [num_TR_1,num_TR_2] = num_TR_change(TR_id,suc1,suc2,popsize);

            %交叉变异
            offspring = CR_MU(num,popsize,crossrate,population,mutationrate,TrainData,k,numofitem,CLU,FrontValue_main,CrowdDistance_main,loVarStd);
            offspring_i = CR_MU_I(T - 1,popsize,crossrate,population_i,mutationrate2,search_space,k,center,FrontValue_Fz,CrowdDistance_Fz,loVarStd_i);
 
%             [~, indices_m] = sort(CrowdDistance_main, 'descend');
%             selected_indices_m = indices_m(1:num_TR_1);

%             [~, indices_f] = sort(CrowdDistance_Fz, 'descend');
%             selected_indices_f = indices_f(1:num_TR_2);


            % 主种群
            main_standardDeviation = std(FrontValue_main);
            w1_main = main_standardDeviation / loVarStd;
            
            if w1_main > 1
                w1_main = 1;
            end

            % debug
%             fprintf("w1_main = %f,w2_mian = %f",w1_main,1-w1_main);

            % 计算得分 这里一定是归一化计算得分

            % 1. FrontValue_main Front Score
            min_FrontValue_main = min(FrontValue_main);
            max_FrontValue_main = max(FrontValue_main);
            FrontValue_main_norm = (FrontValue_main - min_FrontValue_main) / (max_FrontValue_main - min_FrontValue_main);
            % 2. CrowdDistance_main  CrowdDistance Score
            min_CrowdDistance_main = min(CrowdDistance_main);
            max_CrowdDistacne_main = max(CrowdDistance_main);
            CrowdDistance_main_norm = (CrowdDistance_main - min_CrowdDistance_main) / (max_CrowdDistacne_main - min_CrowdDistance_main);

            %3. 计算每一个个体的评分
            Sel_main = w1_main * (1 - FrontValue_main_norm) + (1 - w1_main) * CrowdDistance_main_norm;


            % 辅助种群
            Fz_standardDeviation = std(FrontValue_Fz);
            w1_Fz = Fz_standardDeviation / loVarStd_i;
            
            if w1_Fz > 1
                w1_Fz = 1;
            end

%             % debug
%             fprintf("w1_Fz = %f,w2_Fz = %f",w1_main,1-w1_main);

            % 计算得分 这里一定是归一化计算得分

            % 1. FrontValue_main Front Score
            min_FrontValue_Fz = min(FrontValue_Fz);
            max_FrontValue_Fz = max(FrontValue_Fz);
            FrontValue_Fz_norm = (FrontValue_Fz - min_FrontValue_Fz) / (max_FrontValue_Fz - min_FrontValue_Fz);
            % 2. CrowdDistance_main  CrowdDistance Score
            min_CrowdDistance_Fz = min(CrowdDistance_Fz);
            max_CrowdDistacne_Fz = max(CrowdDistance_Fz);
            CrowdDistance_Fz_norm = (CrowdDistance_Fz - min_CrowdDistance_Fz) / (max_CrowdDistacne_Fz - min_CrowdDistance_Fz);

            %3. 计算每一个个体的评分
            Sel_Fz = w1_Fz * (1 - FrontValue_Fz_norm) + (1 - w1_Fz) * CrowdDistance_Fz_norm;



            % 得分排序
            [~, indices_m] = sort(Sel_main, 'descend');
            selected_indices_m = indices_m(1:num_TR_1);


            [~, indices_f] = sort(Sel_Fz, 'descend');
            selected_indices_f = indices_f(1:num_TR_2);
            
            % 选择迁移解
            choose_population1 = cell(num_TR_1,1);
            choose_population2 = cell(num_TR_2,1);

            for i = 1:num_TR_1
                choose_population1{i} = population{selected_indices_m(i)};
            end

            for i = 1:num_TR_2
                choose_population2{i} = population_i{selected_indices_f(i)};
            end

            
            % 动态维护 主任务个体  P_objectValue FrontValue Distance 
            P_objectValue_1 = CalObj(num,CLU,choose_population1,Ratings,k,Topic);
            [FrontValue_1,~] = Nsort(P_objectValue_1,num_TR_1);
            CrowdDistance_1 = F_distance(P_objectValue_1,FrontValue_1);
        
            % 动态维护 辅助任务个体  P_objectValue FrontValue Distance 
            P_objectValue_2 = CalObj(T - 1,center,choose_population2,Ratings,k,Topic);
            [FrontValue_2,~] = Nsort(P_objectValue_2,num_TR_2);
            CrowdDistance_2 = F_distance(P_objectValue_2,FrontValue_2);

            
            % 知识迁移
            numofuser = num;
            TR_offspring = F_M_transfer(offspring_i,C,numofuser,num_TR_1,Ratings,k,Topic,item_map,crossrate,mutationrate,TrainData,choose_population1,numofitem,popsize,item_sim,T,unknow,CLU,FrontValue_1,CrowdDistance_1);
            TR_offspring_i = M_F_transfer(offspring,num_TR_2,popsize,search_space,center,item_map1,item_sim,T,Topic,k,Ratings,C,choose_population2,crossrate,mutationrate2,TrainData,numofitem,FrontValue_2,CrowdDistance_2);
            
            for i = 1:num_TR_1
                offspring{2*popsize+i} = TR_offspring{i};
            end
            for i = 1:num_TR_2
                offspring_i{2*popsize+i} = TR_offspring_i{i};
            end
               
            % 主任务环境选择
            [population,ParetoSolution,ParetoValue,P_ObjectValue,Next,ParetoProduct,FrontValue_main,CrowdDistance_main] = select(num,CLU,offspring,Ratings,k,Topic,popsize);
            suc1(TR_id) = success(Next,popsize,num_TR_1); % 注：num_TR_1 表示转移的数目
            [num_M_1,num_M_2] = pareto(ParetoProduct,popsize,num_TR_1);


            % 辅助任务环境选择
            [population_i,ParetoSolution_i,ParetoValue_i,P_ObjectValue_i,Next1,ParetoProduct1,FrontValue_Fz,CrowdDistance_Fz] = select(T-1,center,offspring_i,Ratings,k,Topic,popsize);
            suc2(TR_id) = success(Next1,popsize,num_TR_2);
            [num_F_1,num_F_2] = pareto(ParetoProduct1,popsize,num_TR_2);

                
            % 评估转移带来的好处
            num_M(TR_id,1)=num_M_1;num_M(TR_id,2)=num_M_2;num_M(TR_id,3)=num_TR_1;
            num_F(TR_id,1)=num_F_1;num_F(TR_id,2)=num_F_2;num_F(TR_id,3)=num_TR_2;
        else
            offspring = CR_MU(num,popsize,crossrate,population,mutationrate,TrainData,k,numofitem,CLU,FrontValue_main,CrowdDistance_main,loVarStd);
            offspring_i = CR_MU_I(T - 1,popsize,crossrate,population_i,mutationrate2,search_space,k,center,FrontValue_Fz,CrowdDistance_Fz,loVarStd_i);
            [population,ParetoSolution,ParetoValue,~,~,~,FrontValue_main,CrowdDistance_main] = select(num,CLU,offspring,Ratings,k,Topic,popsize);
            [population_i,ParetoSolution_i,ParetoValue_i,~,~,~,FrontValue_Fz,CrowdDistance_Fz] = select(T-1,center,offspring_i,Ratings,k,Topic,popsize);
        end
    end 
end