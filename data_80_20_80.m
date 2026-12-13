%% 1. Load Data (Run this ONCE)
TrainSet = readtable('TrainingWiDS2021.csv', 'TreatAsEmpty', 'NA');
TestSet  = readtable('UnlabeledWiDS2021.csv', 'TreatAsEmpty', 'NA');

%% 2. Inspect & Quick Baseline Clean
summary(TrainSet);

% --- ADDED: Drop columns with >80% missing values ---
missingPctAll = (sum(ismissing(TrainSet)) / height(TrainSet)) * 100;
colsToDrop = missingPctAll > 80;
colsToDrop(strcmp(TrainSet.Properties.VariableNames, 'diabetes_mellitus')) = false; % Keep target
TrainFiltered = TrainSet(:, ~colsToDrop);
fprintf('Dropped %d columns with >80%% missing values.\n', sum(colsToDrop));
% ----------------------------------------------------

numericVars = varfun(@isnumeric, TrainFiltered, 'OutputFormat', 'uniform');
TrainClean = TrainFiltered(:, numericVars);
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

% --- ADDED: Save Test encounter_id and drop ID columns ---
TestIDs = table(TestSet.encounter_id, 'VariableNames', {'encounter_id'});
idCols = {'encounter_id', 'hospital_id', 'icu_id'};
TrainClean = removevars(TrainClean, intersect(TrainClean.Properties.VariableNames, idCols));
TestClean  = removevars(TestClean, intersect(TestClean.Properties.VariableNames, idCols));
% ---------------------------------------------------------

%% --- ADDED: 80/20 Labelled Split for Model Evaluation ---
rng(42); % Reproducible split
cv = cvpartition(TrainClean.diabetes_mellitus, 'HoldOut', 0.2);
TrainSplit        = TrainClean(training(cv), :);
TestLabelledSplit = TrainClean(test(cv), :);
% ---------------------------------------------------------

%% Export v1 (Basic numeric-only data for teammate to start testing)
writetable(TrainClean, 'TrainClean_v1.csv');
writetable(TestClean, 'TestClean_v1.csv');
writetable(TestIDs, 'TestIDs_v1.csv'); % Saved separately for final submission
writetable(TrainSplit, 'TrainSplit_80_80.csv');
writetable(TestLabelledSplit, 'TestLabelledSplit_20_80.csv');
