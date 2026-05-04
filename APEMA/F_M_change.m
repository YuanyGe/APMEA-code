function TR_offspring = F_M_change(offspring_i,C,numofuser,k,T,unknow,item_map,item_sim,popsize,Ratings)
    
%{
    参数说明：
    T: 一个辅助种群中一个个体的长度（用户数目） length(center,1)
    item_map: 大小为user*items的矩阵
    对于每一个用户(行)，考虑每一个用户的搜索空间，每一列对应的物品标号为在搜索空间内的，具有最大相似度的物品下标
    假设item_map(2,3) = 110 则对于用户2来说，物品3的替换可以用物品110
    并且还可以得到 对于用户2来说，物品3已经被其打过分，不能作为推荐物品，并且物品110没有被用户2打过分

%}
    num = popsize;
    indual = zeros(numofuser,k);
    new_TR_offspring = cell(num,1);

    alpha = 0.6;
    beta = 0.4;

    for i = 1:num
        p = offspring_i{i};
        for j = 1:T-1
            % 这里就是论文中提到的扩展机制：原本将用户分类很多聚类，所有聚类中的用户(C中存储)加在一起为所有用户集合（对应原始推荐任务中的个体长度）
            % 将每一个聚类中心的推荐列表直接复制到该聚类的所有用户上
            indual(C{j},:) = repmat(p(j,:),size(C{j},1),1);   
        end
        new_TR_offspring{i} = indual;
    end

    TR_offspring = cell(num,1);
    ind = zeros(1,k);  % 去除在搜索空间之外的物品

    for i = 1:num
        indual = new_TR_offspring{i};

        for j = 1:numofuser
            unknow_j = unknow{j};
            ind = indual(j,:);
            ind1 = ind;
            % ind1 = item_map(j,ind); % 若未推荐过 则还是本身  若推荐过，则换成未推荐过的且最相似的物品
            % 上面这里默认替换为相似度最高的，下面修改为一种加权替换

            % 首先拿到需要替换的物品下标
            need_replace_idx = find(Ratings(j,ind) < 0); % 找到用户i已经推荐过的物品（不需要再被推荐，因此需要被替换成其他物品）

            for m = 1:length(need_replace_idx)
                item = ind(need_replace_idx(m));
                can_rep_sim = item_sim(item,unknow_j);
                can_rep = unknow_j;
                [~,sim_idx] = sort(can_rep_sim,'descend');

                sim_idx = sim_idx(1:k);     % 对应can_rep_sim中的下标
                can_rep = can_rep(sim_idx);  % 对应物品号

                % 得到sim和Ratings
                sim = can_rep_sim(sim_idx);
                rat = Ratings(j,can_rep);

                % sim rat 进行归一化
                minSim = min(sim); maxSim = max(sim);
                sim = (sim - minSim) / (maxSim - minSim);
                minrat = min(rat); maxrat = max(rat);
                rat = (rat - minrat) / (maxrat - minrat);

                % 加权求评分
                res = alpha * sim + beta * rat;
                [~,MaxIdx] = max(res);
                objRep = can_rep(MaxIdx);

                ind1(need_replace_idx(m)) = objRep;
            end




            % 下面if里处理的情况为：有可能在一个用户的推荐列表中出现了两个已经被评分过的物品，并且这两个物品的相似度比较高（即在
            % 替换矩阵item_map中标注的替换是一样的，这时ind1可能就会出现重复,下面举一个例子
            % 推荐列表              1 2 3 4 5
            % item_map 替换后       1 23 42 4 1
            % 这里意味着物品2 3 5均被替换过，并且item_map中记录的是可以替换当前物品的最相似物品 
            % 5的最相似物品为1，但是1已经存在于推荐列表中，因此就需要继续找替代，下面代码就是完成了寻找替代，基于item_sim寻找次相似
            % 次次相似等物品
             
            [~,ia,~] = unique(ind1);
            if length(ia) ~= k
                a = [1:k];
                a(:,ia) = [];
                for l = 1:length(a)
                    item_id = ind1(a(l));
                    [~,I] = sort(item_sim(item_id,:),'descend');
                    for h = 1:1000  % I(h) 为物品id 
                        if (numel(find(unknow_j == I(h))) ~= 0) && (numel(find(ind1 == I(h))) == 0)
                            ind1(a(l)) = I(h);
                            break;
                        end
                    end
                end 
            end
            indual(j,:) = ind1; 
        end

        TR_offspring{i} = indual;
    end

end
















