function TR_offspring_i = M_F_change_pinlv(TR_offspring,C,T,k,num_TR,search_space,center,item_sim)
    
%{
    参数说明
%}
    TR_offspring_i = cell(num_TR,1);
    indual = zeros(T - 1,k);
    
    for j = 1:num_TR
        flag = TR_offspring{j};
        for i = 1:T-1
            
            user_id = center(i);

            in = flag(C{i},:); % 选出一个聚类中的个体数目
            x = in(:); % 将这个聚类中的所有物品展开
            x = sort(x);
            d = diff([x;max(x) + 1]);
            count = diff(find([1;d]));  % 通过差分计算 得到每一个数字出现的次数
            y = [x(find(d)) count];
            y_count = y(:,2);
            [~,I] = sort(y_count,'descend');
            y_num = y(:,1);

            ind = y_num(I(1:k)).';
%             % 调节ind于中心用户的搜索空间中
%             new_ind = zeros(1,k);
%             item = search_space{user_id};
% 
%             if length(intersect(item,ind)) == k % 特判 都在搜索空间内
%                 new_ind = ind;
%             else
%                 for i = 1:k
%                     a = ind(i);
%                     if(ismember(a,item))
%                         new_ind(i) = a;
%                     else
%                         j = 1;
%                         while 1
%                             [~,sim_max] = sort(item_sim(a,:),'descend');
%                             if (~ismember(sim_max(j),new_ind)) && (ismember(sim_max(j),item)) % 物品必须在搜索空间内 并且不是已经存在于推荐列表中
%                                 new_ind(i) = sim_max(j);
%                                 break;
%                             else
%                                 j = j + 1;
%                             end  
%                         end
%                     end
%                 end
%                 ind = new_ind;
%             end
            % --------------------------
            ind = modify(ind,search_space,user_id,item_sim,k);
            indual(i,:) = ind;
        end
        TR_offspring_i{j} = indual;
    end
end