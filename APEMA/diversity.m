function indualdiversity = diversity(Topic,indual)
%  DIVERSITY 此函数的简短摘要。
% 
% 此函数的详细说明。
indualdiversity = 0;
n = size(indual,2);
top = [];
indiv = zeros(n,1);
for i = 1:n
    top = [top Topic{indual(i)}];
    indiv(i) = numel(Topic{indual(i)});
end

num = numel(top);
n = numel(unique(top));
indiv = indiv / num;
q = ones(n,1,"double");
for i = 1:n
    count = 0;
    for j = i+1:num
        if top(i) == top(j)&&top(i) > 0
           count = count + 1; 
           top(j) = 0;
        end
    end
    q(i) = q(i) + count;
end
q = q/num;
H = 0;
for i = 1:n
    H =H + q(i,1) * log(q(i,1));
end
H = 0 - H;
Div = H*n/19;

n = size(indual,2);
for i = 1:n
    if indiv(i) == 0
        indualdiversity = indualdiversity + indiv(i);
    else
        indualdiversity = indualdiversity + (indiv(i)*log(indiv(i)));
    end
end
indualdiversity =0 - indualdiversity * Div;

