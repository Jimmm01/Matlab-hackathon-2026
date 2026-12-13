%% 1. Load Data (Run this ONCE)
TrainSet = readtable('TrainingWiDS2021.csv', 'TreatAsEmpty', 'NA');
TestSet  = readtable('UnlabeledWiDS2021.csv', 'TreatAsEmpty', 'NA');

%% 2. Inspect & Quick Baseline Clean
summary(TrainSet);

numericVars = varfun(@isnumeric, TrainSet, 'OutputFormat', 'uniform');
TrainClean = TrainSet(:, numericVars);
TrainClean = fillmissing(TrainClean, 'constant', median(TrainClean{:,:}, 'omitnan'));

%% 3. Check Missing Percentage & Plot (Re-run this as much as you want)
missingPct = (sum(ismissing(TrainSet)) / height(TrainSet)) * 100;

missingTable = table(TrainSet.Properties.VariableNames', missingPct', ...
    'VariableNames', {'Column', 'MissingPct'});
missingTable = sortrows(missingTable, 'MissingPct', 'descend');

disp(missingTable(1:20, :));

figure;
barh(categorical(missingTable.Column(1:20)), missingTable.MissingPct(1:20));
xlabel('Missing Percentage (%)');
title('Top 20 Columns with Missing Data');

%% Hour 1: Match TestSet to TrainClean
% 1. Keep the exact same predictor columns (excluding the target column)
predictorCols = setdiff(TrainClean.Properties.VariableNames, {'diabetes_mellitus'});
TestClean = TestSet(:, predictorCols);

% 2. Fill missing values in TestClean using TrainClean's medians (prevents data leakage)
trainMedians = median(TrainClean{:, predictorCols}, 'omitnan');
TestClean = fillmissing(TestClean, 'constant', trainMedians);

%% Export v1 (Basic numeric-only data for teammate to start testing)
writetable(TrainClean, 'TrainClean_v1.csv');
writetable(TestClean, 'TestClean_v1.csv'); % encounter_id is already inside TestClean
%%
repo = gitrepo;
push(repo);
