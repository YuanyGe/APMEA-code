function newspop = crossNew(crossindual,indual1,indual2,crossrate,num,Rank,Distance,w1)
%{
    
%}
    newspop = [];
    
    indual1_idx = crossindual(1,1);
    indual2_idx = crossindual(1,2);

%     % 计算评估
%     if Rank(indual1_idx) ~= Rank(indual2_idx)
%         lamda = Rank(indual1_idx) / (Rank(indual1_idx) + Rank(indual2_idx));
%     else
%         lamda = Distance(indual2_idx) / (Distance(indual1_idx) + Distance(indual2_idx));
%     end

    score_rank = Rank(indual1_idx) / (Rank(indual1_idx) + Rank(indual2_idx));
    score_dist = Distance(indual2_idx) / (Distance(indual1_idx) + Distance(indual2_idx));

    lamda = w1 * score_rank + (1 - w1) * score_dist;

    for m = 1:num
        lia = ismember(indual1(m,:),indual2(m,:));
        lib = ismember(indual2(m,:),indual1(m,:));

        lia1 = find(lia == 1);
        lia2 = find(lia == 0);  % indual1 中独有的物品 下标
        lib1 = find(lib == 1);
        lib2 = find(lib == 0);  % indual2 中独有的物品 下标

        %{
            简单推理：
            1. indual1 和 indual2 等长
            2. lia1 和 lib1 等长 （可以理解为A∩B = B∩A)
            3. len(lia1) + len(lia2) = len(lia) = len(lib) = len(lib1) +
            len(lib2)
                =>  len(lia2) == len(lib2)
        %}
         
        newdual = indual1(m,lia1); % 两者都有的物品一定要放到里面
        len1 = length(lia2); % 接下来处理两者独有的部分

        for n = 1:len1
            rad = rand;
            if rad < lamda  % 这里crossrate 0.9 选择要不要和另者换一下  大概率要交换一下（即改变自身）
                newdual = [newdual indual2(m,lib2(n))];
        else
                newdual = [newdual indual1(m,lia2(n))];
            end
        end

        newspop = [newspop;newdual];
    end

end