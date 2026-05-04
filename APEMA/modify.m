function new_ind = modify(ind,search_space,user_id,item_sim,k)
%MODIFY 此处显示有关此函数的摘要
%   此处显示详细说明
    new_ind=zeros(1,k);
    item=search_space{user_id};
    if length(intersect(item,ind))==k
        new_ind=ind;
    else
        for i=1:k
            a=ind(i);
            if ismember(a,item)
                ind(i)=a;
            else
                j=1;
                while 1
                    [~,sim_max]=sort(item_sim(a,:),'descend');
                    if ~ismember(sim_max(j),ind)&&ismember(sim_max(j),item)
                        ind(i)=sim_max(j);
                        break;
                    else
                        j=j+1;
                    end
                end
            end
        end
        new_ind=ind;
    end
    if(length(unique(new_ind))~=10)
       aaaa=1;
    end
end

