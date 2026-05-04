function offspring = CR_MU_I(num,popsize,crossrate,population,mutationRate,search_space,k,center,FrontValue,Distance,loVarStd_i)
    
    offspring = cell(2*popsize,1);
    

    standardDeviations = std(FrontValue);
    w1 = standardDeviations / loVarStd_i;
    if w1 > 1
        w1 = 1;
    end

    for i = 1:popsize
        crossindual = randperm(popsize,2);
        indual1 = population{crossindual(1,1)};
        indual2 = population{crossindual(1,2)};
        % newspop = cross(indual1,indual2,crossrate,num);
        newspop = crossNew(crossindual,indual1,indual2,crossrate,num,FrontValue,Distance,w1);

        % 在这里直接写了突变，而主任务突变写成函数  这里真的......
        mutationVector = rand(num,k);

        for p = 1:num
            user_id = center(p);
            item = search_space{user_id};
            item = setdiff(item,newspop(p,:));  % 突变只会使用新个体
            location = find(mutationVector(p,:) < mutationRate);
            if(~isempty(location))
                muta = randperm(length(item(1,:)),length(location));
                mutation = item(1,muta);  % 随机下标选取
                newspop(p,location) = mutation;
            end
        end

        offspring{i} = newspop;
    end
    
    offspring(popsize + 1:2*popsize) = population;
end