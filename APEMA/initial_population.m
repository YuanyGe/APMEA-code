function [population] = initial_population(CLU,num,popsize,k,Ratings,unknow,num_unknow)
%{
    CLU: 用户下标映射
    num: 用户数目 num_of_user 
    popsize: 种群大小
    k: 推荐列表长度
    Ratings: user对未打分项目进行与测评分后得到的结果
    unknow: user未打分项目的id
    num_unknow: 每一个user未打分项目的数量 如：user1 未打分items有1459个 （对于数据集movieslen处理）
%}
    population = cell(popsize,1);
    indual = zeros(num,k);

    for i = 1:num
        user_id = CLU(i);
        [~,I] = sort(Ratings(user_id,:),"descend"); % 对预测评分进行降序排序
        indual(i,:) = I(1:k);
    end
    population{1} = indual;

    for i = 2:popsize
        indual = zeros(num,k);
        for j = 1:num
            user_id = CLU(j);
            item = unknow{user_id};
            p = randperm(num_unknow(user_id),k);
            indual(j,:) = item(p);
        end

        population{i} = indual;
    end
end

