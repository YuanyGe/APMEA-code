function [num_TR_1,num_TR_2] = num_TR_change(TR_id,suc1,suc2,popsize)
%NUM_TR_CHANGE 此处显示有关此函数的摘要
%   此处显示详细说明
    if TR_id==1
        num_TR_1=popsize;
        num_TR_2=popsize;
    elseif TR_id<5
        rate1=sum(suc1(1:TR_id))/TR_id;%平均成功率
        num_TR_1=round(rate1*popsize);
        rate2=sum(suc2(1:TR_id))/TR_id;%平均成功率
        num_TR_2=round(rate2*popsize);
    else
        rate1=sum(suc1(TR_id-4:TR_id))/5;
        num_TR_1=round(rate1*popsize);
        rate2=sum(suc2(TR_id-4:TR_id))/5;
        num_TR_2=round(rate2*popsize);
    end
    if num_TR_2==0
       num_TR_2=5;       
    end
    if num_TR_1==0
       num_TR_1=5;
    end
end

