function population = initial_population_i(popsize,k,Ratings,search_space,center,T)
%INITIAL_POPULATION_I 此处显示有关此函数的摘要
%   此处显示详细说明
    population = cell(popsize,1);
    a=zeros(T-1,k);
    for i=1:T-1
        user_id=center(i);
        [~,I]=sort(Ratings(user_id,:),'descend');
        a(i,:)=I(1:k);
    end

    
    population{1}=a;
    n=length(search_space{1});
    for i=2:popsize
        for j=1:T-1
            user_id=center(j);
            item=search_space{user_id};
            p=randperm(n,k);
            a(j,:)=item(p);
        end
        population{i}=a;
    end
end


% ws
% T 辅助种群中 中心用户的数目 + 1
%
%
%
%
%
%
%

