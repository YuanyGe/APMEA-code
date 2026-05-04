function [num1,num2] = pareto(ParetoProduct,popsize,num_TR)
    % 函数说明 此函数是用来判断转移解在最终解（pareto最前沿面）所占比例
    % 即判断 主任务和辅助任务之间的知识迁移 对最终解产生的影响情况

    a = [2*popsize+1,2*popsize+num_TR];

    D = intersect(ParetoProduct,a);

    num1 = length(ParetoProduct);
    num2 = length(D); 
end