function offspring = CR_MU(num,popsize,crossrate,population,mutationrate,TrainData,k,numofitem,CLU,Frontvalue,CrowdDistance,loVarStd)
%{
    参数说明：
%}

    offspring = cell(2*popsize,1);
    
    standardDeviations = std(Frontvalue);
    w1 = standardDeviations / loVarStd;
    if w1 > 1
        w1 = 1;
    end

    for i = 1:popsize
        crossindual = randperm(popsize,2);
        indual1 = population{crossindual(1,1)};
        indual2 = population{crossindual(1,2)};
        % newspop = cross(indual1,indual2,crossrate,num);
        newspop = crossNew(crossindual,indual1,indual2,crossrate,num,Frontvalue,CrowdDistance,w1);
        newspop = mutation(newspop,mutationrate,num,k,TrainData,numofitem,CLU);
        offspring{i} = newspop;
    end

    offspring(popsize + 1:2 *popsize) = population;
end