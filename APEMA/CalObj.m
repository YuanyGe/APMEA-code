function P_objectValue = CalObj(num,CLU,offspring,Ratings,k,Topic)
    off_size = numel(offspring);
    P_objectValue = zeros(off_size,2);
    for x = 1:off_size
        matrixrating = 0;
        thepop = offspring{x};
        ditopic = 0;
        for y = 1:num
            user = CLU(y);
            indualrating = Ratings(user,:);
            rowrating = sum(indualrating(thepop(y,:)));
            if rowrating<0
                aaa=1;
            end
            matrixrating = matrixrating + rowrating;
            indualdiversity = diversity(Topic,thepop(y,:));
            ditopic = ditopic + indualdiversity;
        end
        P_objectValue(x,1) = matrixrating/(num*k);  % accurate
        P_objectValue(x,2) = ditopic/num;   % diversity
    end
end

%ws
%   CLU 中心用户
%   offspring 根据核心用户得到的种群
%   num 中心用户数目 也是一个个体的列长度
%
%
%