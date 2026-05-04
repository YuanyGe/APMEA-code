function CrowdDistance = F_distance(Functionvalue,Frontvalue)
%{
    参数说明：
    FunctionValue：P_objectValue 评分关系 
    Frontvalue: 一个种群内的个体之间的支配关系 （分层支配关系）
%}
    [N,M] = size(Functionvalue);  % N: 种群大小（种群内个体的数目）  M: 目标函数的个数
    CrowdDistance = zeros(1,N);

    Fronts = setdiff(unique(Frontvalue),inf); % 去除inf的支配号  为一个向量，内元素为 1 2 3 4 5 ……

    for f = 1:length(Fronts)  % length(Fronts) 可以表示为参与排序的个体数目 在Nsort中已经说明，这部分一定大于popsize
        Front = find(Frontvalue == Fronts(f));  % 这样得到的是具有同一支配号的个体下标
        Fmax = max(Functionvalue(Front,:),[],1); % 获取每一层中的最大值（多个目标的最大值）
        Fmin = min(Functionvalue(Front,:),[],1);

        for i = 1:M  % 在此提醒：M为目标函数的个数
            [~,Rank] = sortrows(Functionvalue(Front,i));
            CrowdDistance(Front(Rank(1))) = inf;
            CrowdDistance(Front(Rank(end))) = inf;

            for j = 2 : length(Front) - 1
                CrowdDistance(Front(Rank(j))) = CrowdDistance(Front(Rank(j))) + (Functionvalue(Front(Rank(j + 1)),i) - Functionvalue(Front(Rank(j - 1)),i)) / (Fmax(i) - Fmin(i));
            end
        end



    end



end