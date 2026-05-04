function [FrontNO,MaxNO] = Nsort(FunctionValue,nsort)
%{
    参数说明：
    FunctionValue: 评分指标
    nsort:
%}
    [M,N] = size(FunctionValue);  % M:种群大小（种群内个体的数目,如果一个种群内有100个个体，就理解为有一百张推荐列表）   N:评价指标的数目
    MaxNO = 0;
    FrontNO = inf(1,M);
    [FunctionValue,rank] = sortrows(FunctionValue,'descend'); % FunctionValue 是排序后的结果，rank是排序后的结果在排序前结果对应的下标
    cz = zeros(1,M);

    while sum(cz) < nsort
        d = cz;
        MaxNO = MaxNO + 1; % 这个表示支配层 

        for i = 1:M  % 这一个大循环用来得到所有种群之间的支配关系
            if ~d(i)
                for j = i+1:M
                    if ~d(j)
                        k = 1;
                        for m = 2:N
                            if FunctionValue(i,m) < FunctionValue(j,m)
                                k = 0;
                                break;
                            end
                        end

                        if k == 1
                            d(j) = 1;
                        end
                    end
                end
                FrontNO(rank(i)) = MaxNO;
                cz(i) = 1;
            end
        end
    end

end