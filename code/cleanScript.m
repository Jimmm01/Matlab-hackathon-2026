clear
%% 1. Load Data (Run this ONCE)
TrainSet = readtable('TrainingWiDS2021.csv', 'TreatAsEmpty', 'NA');
TestSet  = readtable('UnlabeledWiDS2021.csv', 'TreatAsEmpty', 'NA');

%% 2. Inspect & Quick Baseline Clean
summary(TrainSet);

numericVars = varfun(@isnumeric, TrainSet, 'OutputFormat', 'uniform');
TrainClean = TrainSet(:, numericVars);
TrainClean = fillmissing(TrainClean, 'constant', median(TrainClean{:,:}, 'omitnan'));
%{
%% 3. Check Missing Percentage & Plot (Re-run this as much as you want)
missingPct = (sum(ismissing(TrainSet)) / height(TrainSet)) * 100;

missingTable = table(TrainSet.Properties.VariableNames', missingPct', ...
    'VariableNames', {'Column', 'MissingPct'});
missingTable = sortrows(missingTable, 'MissingPct', 'descend');

disp(missingTable(1:100, :));

figure;
barh(categorical(missingTable.Column(1:100)), missingTable.MissingPct(1:100));
xlabel('Missing Percentage (%)');
title('Top 20 Columns with Missing Data');
%}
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
%% TestV2: Copy & Drop IDs (Keep encounter_id for submission)
TestV2 = TestSet;

testDropIDs = {'Var1', 'hospital_id', 'icu_id'};
TestV2 = removevars(TestV2, intersect(testDropIDs, TestV2.Properties.VariableNames));

fprintf('TestV2 columns left: %d\n', width(TestV2));

%% TrainV2: Copy & Drop IDs (Drop encounter_id too so the model doesn't memorize rows)
TrainV2 = TrainSet;

trainDropIDs = {'Var1', 'encounter_id', 'hospital_id', 'icu_id'};
TrainV2 = removevars(TrainV2, intersect(trainDropIDs, TrainV2.Properties.VariableNames));

fprintf('TrainV2 columns left: %d | TestV2 columns left: %d\n', width(TrainV2), width(TestV2));
%% Step 3: Drop Mostly-Empty Columns (Calculated on TrainV2 ONLY)
cutoff = 80; % Change this to 50, 75, or 90 based on your chosen branch

% 1. Calculate missing % per column in TrainV2
missingPctV2 = (sum(ismissing(TrainV2)) / height(TrainV2)) * 100;

% 2. Find column names exceeding the cutoff (never drop the target column!)
dropCols = TrainV2.Properties.VariableNames(missingPctV2 > cutoff);
dropCols = setdiff(dropCols, {'diabetes_mellitus'});

fprintf('Columns exceeding %d%% missing: %d\n', cutoff, numel(dropCols));

% 3. Drop the exact same columns from BOTH TrainV2 and TestV2
TrainV2 = removevars(TrainV2, dropCols);
TestV2  = removevars(TestV2, intersect(dropCols, TestV2.Properties.VariableNames));

fprintf('Remaining columns -> TrainV2: %d | TestV2: %d\n', width(TrainV2), width(TestV2));
%% Step 4: Standardize Text / Categorical Columns
isText = varfun(@(x) iscellstr(x) || isstring(x) || iscategorical(x), TrainV2, 'OutputFormat', 'uniform');
textCols = TrainV2.Properties.VariableNames(isText);

fprintf('Text columns found: %d\n', numel(textCols));
disp(textCols');

for i = 1:numel(textCols)
    col = textCols{i};

    % Convert to string and replace missing or blank entries with "Missing"
    trStr = string(TrainV2.(col));
    trStr(ismissing(trStr) | strlength(strtrim(trStr)) == 0) = "Missing";
    TrainV2.(col) = trStr;

    if ismember(col, TestV2.Properties.VariableNames)
        teStr = string(TestV2.(col));
        teStr(ismissing(teStr) | strlength(strtrim(teStr)) == 0) = "Missing";
        TestV2.(col) = teStr;
    end
end
%% writetable
writetable(TrainV2, 'Train_StructuralClean.csv');
writetable(TestV2,  'Test_StructuralClean.csv');

%%
%% --- ADDED: 80/20 Labelled Split for Model Evaluation ---
rng(42); % Reproducible split
cv = cvpartition(TrainV2.diabetes_mellitus, 'HoldOut', 0.2);
TrainSplit        = TrainV2(training(cv), :);
TestLabelledSplit = TrainV2(test(cv), :);

%% --- Post-Split Clean (Fit ONLY on TrainSplit) & Export for Classification Learner ---
isNum = varfun(@isnumeric, TrainSplit, 'OutputFormat', 'uniform');
numCols = setdiff(TrainSplit.Properties.VariableNames(isNum), {'diabetes_mellitus', 'encounter_id'});

% 1. Fit medians strictly on TrainSplit (prevents data leakage)
trainMeds = median(TrainSplit{:, numCols}, 1, 'omitnan');

for i = 1:numel(numCols)
    col = numCols{i};
    TrainSplit.(col)        = fillmissing(TrainSplit.(col),        'constant', trainMeds(i));
    TestLabelledSplit.(col) = fillmissing(TestLabelledSplit.(col), 'constant', trainMeds(i));
    if ismember(col, TestV2.Properties.VariableNames)
        TestV2.(col)        = fillmissing(TestV2.(col),            'constant', trainMeds(i));
    end
end

% 2. Drop any constant (zero-variance) numeric columns so Logistic Regression stays clean
constCols = numCols(std(TrainSplit{:, numCols}, 0, 1) == 0);
if ~isempty(constCols)
    fprintf('Dropping %d constant column(s).\n', numel(constCols));
    TrainSplit        = removevars(TrainSplit, constCols);
    TestLabelledSplit = removevars(TestLabelledSplit, constCols);
    TestV2            = removevars(TestV2, intersect(constCols, TestV2.Properties.VariableNames));
end

% 3. Final check & export
fprintf('Remaining NaNs -> Train: %d | Val: %d | Test: %d\n', ...
    sum(ismissing(TrainSplit), 'all'), ...
    sum(ismissing(TestLabelledSplit), 'all'), ...
    sum(ismissing(TestV2), 'all'));

writetable(TrainSplit,        'Train_Ready.csv');
writetable(TestLabelledSplit, 'Val_Ready.csv');
writetable(TestV2,            'Test_Ready.csv');
disp('All 3 Ready CSVs exported for Classification Learner!');
