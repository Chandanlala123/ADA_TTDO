function [bestSolution] = TasMonioanDevil(T)
    % Objective function (e.g., Sphere function)
    % objectiveFunction = @(x) sum(x.^2);  % Example: Sphere function
    objectiveFunction = @(x) funsum(x);  % Example: Sphere function
    
    % Problem Definition
    nVars = 2; % Number of decision variables
    maxIter = 1000; % Maximum number of iterations
    populationSize = 50; % Population size
    maxFunEvals = 10000; % Maximum number of function evaluations
    
    % Event trigger parameters
    eventThreshold = 1e-4; % Event trigger threshold for triggering updates
    eventTriggerFlag = false; % Initial flag to indicate event triggering
    eventCount = 0; % Event trigger counter
    
    % Initialize Population
    population = rand(populationSize, nVars) * 10 - 5; % Random initialization between -5 and 5
    population =[0.9186 .1;0.9186 .2;0.9186 .3;0.9186 .4;0.9186 .5;0.9186 .6;0.9186 .7;0.9186 .8;0.9186 .9;0.9186 1;
        0.918 .1;0.918 .2;0.918 .3;0.918 .4;0.918 .5;0.918 .6;0.918 .7;0.918 .8;0.918 .9;0.918 1;
        0.91 .1;0.91 .2;0.91 .3;0.91 .4;0.91 .5;0.91 .6;0.91 .7;0.91 .8;0.91 .9;0.91 1;
        0.9 .1;0.9 .2;0.9 .3;0.9 .4;0.9 .5;0.9 .6;0.9 .7;0.9 .8;0.9 .9;0.9 1;
        0.89 .1;0.89 .2;0.89 .3;0.89 .4;0.89 .5;0.89 .6;0.89 .7;0.89 .8;0.89 .9;0.89 1];
    fitness = zeros(populationSize, 1);
    bestSolution = population(1, :);
    bestFitness = Inf;
    
    % Main Loop
    for iter = 1:maxIter
        % Evaluate Fitness
        for i = 1:populationSize
            fitness(i) = objectiveFunction([population(i, :) T]);
        end
        
        % Update Best Solution
        [currentBestFitness, bestIdx] = min(fitness);
        if currentBestFitness < bestFitness
            bestFitness = currentBestFitness;
            bestSolution = population(bestIdx, :);
        end
        
        % Event Triggering Mechanism (e.g., if fitness improvement below threshold)
        if bestFitness < eventThreshold
            eventTriggerFlag = true; % Trigger event
        end
        
        % Update Population with the "Devil" Movement
        for i = 1:populationSize
            if eventTriggerFlag
                % Perform "Devil" Movement (exploration phase)
                delta = randn(1, nVars) * 0.00001; % Small random movement
                population(i, :) = population(i, :) + delta; % Update position
            else
                % Exploitation (local search phase)
                delta = randn(1, nVars) * 0.00002; % Smaller movement for exploitation
                population(i, :) = population(i, :) + delta; % Update position
            end
        end
        
        % Event Trigger Reset
        if eventTriggerFlag
            eventCount = eventCount + 1;
            if eventCount >= 10  % After 10 events, reset the trigger
                eventTriggerFlag = false;
                eventCount = 0;
            end
        end
        
        % Output Progress
        if mod(iter, 100) == 0
            %disp(['Iteration: ', num2str(iter), ' Best Fitness: ', num2str(bestFitness)]);
        end
        
        % Stop if max function evaluations are reached
        if sum(fitness) > maxFunEvals
            %disp('Max function evaluations reached.');
            break;
        end
    end
    
    % Display the best solution found
    % disp('Best Solution Found:');
    % disp(bestSolution);
    % disp('Best Fitness:');
    % disp(bestFitness);

end


function [cost] = funsum(x)
 % Parameters of the battery model
    SOC = x(1);  % State of Charge (SOC)
    chargeRate = x(2);  % Charging rate (0 to 1)
    temperature = x(3);% Temperature in Celsius
    
    % Energy loss due to inefficient charging
    efficiencyLoss = 0.05 * chargeRate;
    
    % Battery life degradation based on SOC (avoid deep discharge or overcharge)
    batteryLifeLoss = (SOC - 0.5)^2;  % Penalize too low or too high SOC
    
    % Temperature-related performance loss (high temp reduces efficiency)
    tempLoss = max(0, (temperature - 25)/10);  % Loss increases with temp above 25°C
    
    % Objective function: minimize energy loss and battery degradation
    cost = efficiencyLoss + batteryLifeLoss + tempLoss;

end