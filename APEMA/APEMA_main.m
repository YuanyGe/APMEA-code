clear;
clc;

% load();

Generations = 500;
popsize = 50;
k = 10;
crossrate = 0.9;
mutationrate = 0.01;
T = length(center) + 1;
 
CLU = [1:numofuser];
num = numofuser;
num_TR = 5;


for i = 1:5
    i
    tic;
    population = initial_population(CLU,num,popsize,k,Ratings,unknow,num_unknow);
    population_i = initial_population_i(popsize,k,Ratings,search_space,center,T);
    P_objectValue_i = CalObj(T - 1,center,population_i,Ratings,k,Topic);
    [ParetoSolution,ParetoValue,ParetoSolution_fz,ParetoValue_fz,suc1,suc2,FrontValueGen] = evolution_transfer(Ratings,Topic,Generations,num,popsize,crossrate,population,population_i,mutationrate,TrainData,k,numofitem,CLU,item_map,item_sim,center,C,search_space,T,num_TR,item_map1,unknow,1);
    time = toc;
    
end
