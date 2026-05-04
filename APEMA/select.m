function [population,ParetoSolution,ParetoValue,P_objectValue,Next,ParetoProduct,FrontValue,CrowdDistance] = select(num,CLU,offspring,Ratings,k,Topic,popsize)
%{
    参数说明：

%}
    P_objectValue = CalObj(num,CLU,offspring,Ratings,k,Topic);

    a = P_objectValue(:,1);

    if(length(find(a < 0)) ~= 0)
       l = 1; 
    end

    [FrontValue,MaxFront] = Nsort(P_objectValue,popsize);
    CrowdDistance = F_distance(P_objectValue,FrontValue);

    Next = zeros(1,popsize);
    NoN = numel(FrontValue,FrontValue < MaxFront);
    Next(1:NoN) = find(FrontValue < MaxFront);

    Last = find(FrontValue == MaxFront);
    [~,Rank] = sort(CrowdDistance(Last),'descend');
    Next(NoN+1:popsize) = Last(Rank(1:popsize - NoN));

    population = offspring(Next);
    FrontValue = FrontValue(Next);
    CrowdDistance = CrowdDistance(Next);

    Pop = population;
    ParetoProduct = Next(find(FrontValue == 1));
    ParetoSolution = offspring(ParetoProduct);
    ParetoValue = P_objectValue(ParetoProduct,:);
end