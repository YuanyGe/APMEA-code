function newspop = mutation(newspop,mutationRate,num,k,TrainData,numofitem,CLU)
    
    mutationvector = rand(num,k);

    for p = 1:num
        rate = (1:numofitem);  % 这里存的是所有物品的标号，在之后从rate中去除不合法的可突变物品，然后辅助突变操作
        conne = [newspop(p,:) TrainData{CLU(p)}];
        conne = unique(conne);  % 这里实现去重，实质上是保证突变结果不能出现已经推荐过的物品和当前已经正在推荐的物品
        rate(:,conne) = [];

        location = find(mutationvector(p,:) < mutationRate);

        if(~isempty(location))
            muta = randperm(length(rate(1,:)),length(location));
            mutation = rate(1,muta);
            newspop(p,location) = mutation; 
        end
    end
end