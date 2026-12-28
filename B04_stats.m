% Initialize arrays to hold performance index data for post phase of d1, d2, and d3
performance_t1_d1_post = [];
performance_c1_d1_post = [];
performance_t1_d2_post = [];
performance_c1_d2_post = [];
performance_t1_d3_post = [];
performance_c1_d3_post = [];

% Loop through the animal structure and extract data for d1, d2, d3 post for both t1 and c1 groups
for i = 1:length(animal)
    currentAnimal = animal(i);
    
    % Ensure 'performance_index_binned' field exists and is not empty
    if isfield(currentAnimal.data, 'performance_index_binned') && ~isempty(currentAnimal.data.performance_index_binned)
        
        % Check for d1 post (t1 and c1)
        if strcmp(currentAnimal.day, 'd1') && strcmp(currentAnimal.phase, 'post')
            if strcmp(currentAnimal.group, 't1')
                performance_t1_d1_post(end+1) = nanmean(currentAnimal.data.performance_index_binned);
            elseif strcmp(currentAnimal.group, 'c1')
                performance_c1_d1_post(end+1) = nanmean(currentAnimal.data.performance_index_binned);
            end
        end
        
        % Check for d2 post (t1 and c1)
        if strcmp(currentAnimal.day, 'd2') && strcmp(currentAnimal.phase, 'post')
            if strcmp(currentAnimal.group, 't1')
                performance_t1_d2_post(end+1) = nanmean(currentAnimal.data.performance_index_binned);
            elseif strcmp(currentAnimal.group, 'c1')
                performance_c1_d2_post(end+1) = nanmean(currentAnimal.data.performance_index_binned);
            end
        end
        
        % Check for d3 post (t1 and c1)
        if strcmp(currentAnimal.day, 'd3') && strcmp(currentAnimal.phase, 'post')
            if strcmp(currentAnimal.group, 't1')
                performance_t1_d3_post(end+1) = nanmean(currentAnimal.data.performance_index_binned);
            elseif strcmp(currentAnimal.group, 'c1')
                performance_c1_d3_post(end+1) = nanmean(currentAnimal.data.performance_index_binned);
            end
        end
    else
        % Print a warning if performance_index_binned is missing or empty
        fprintf('Warning: Missing or empty performance_index_binned for animal %d\n', i);
    end
end

% Perform statistical tests between t1 and c1 for d1 post, d2 post, and d3 post
[~, p_d1_post] = ttest2(performance_t1_d1_post, performance_c1_d1_post);
[~, p_d2_post] = ttest2(performance_t1_d2_post, performance_c1_d2_post);
[~, p_d3_post] = ttest2(performance_t1_d3_post, performance_c1_d3_post);

% Print p-values
fprintf('p-value for comparison between t1 d1 post and c1 d1 post: %.4f\n', p_d1_post);
fprintf('p-value for comparison between t1 d2 post and c1 d2 post: %.4f\n', p_d2_post);
fprintf('p-value for comparison between t1 d3 post and c1 d3 post: %.4f\n', p_d3_post);

% Prepare data for plotting
mean_t1_post = [nanmean(performance_t1_d1_post), nanmean(performance_t1_d2_post), nanmean(performance_t1_d3_post)];
sem_t1_post = [nanstd(performance_t1_d1_post) / sqrt(sum(~isnan(performance_t1_d1_post))), ...
               nanstd(performance_t1_d2_post) / sqrt(sum(~isnan(performance_t1_d2_post))), ...
               nanstd(performance_t1_d3_post) / sqrt(sum(~isnan(performance_t1_d3_post)))];

mean_c1_post = [nanmean(performance_c1_d1_post), nanmean(performance_c1_d2_post), nanmean(performance_c1_d3_post)];
sem_c1_post = [nanstd(performance_c1_d1_post) / sqrt(sum(~isnan(performance_c1_d1_post))), ...
               nanstd(performance_c1_d2_post) / sqrt(sum(~isnan(performance_c1_d2_post))), ...
               nanstd(performance_c1_d3_post) / sqrt(sum(~isnan(performance_c1_d3_post)))];

% Plot the data
figure;
hold on;

% Add jitter to individual data points for better visibility
jitter = 0.05;

% Scatter plot for t1 (test group) post for d1, d2, d3
scatter(1 * ones(size(performance_t1_d1_post)) + randn(size(performance_t1_d1_post)) * jitter, ...
    performance_t1_d1_post, 'filled', 'MarkerFaceColor', [1 0.5 0], 'MarkerFaceAlpha', 0.6, 'SizeData', 70);
scatter(2 * ones(size(performance_t1_d2_post)) + randn(size(performance_t1_d2_post)) * jitter, ...
    performance_t1_d2_post, 'filled', 'MarkerFaceColor', [1 0.5 0], 'MarkerFaceAlpha', 0.6, 'SizeData', 70);
scatter(3 * ones(size(performance_t1_d3_post)) + randn(size(performance_t1_d3_post)) * jitter, ...
    performance_t1_d3_post, 'filled', 'MarkerFaceColor', [1 0.5 0], 'MarkerFaceAlpha', 0.6, 'SizeData', 70);

% Scatter plot for c1 (control group) post for d1, d2, d3
scatter(1 * ones(size(performance_c1_d1_post)) + randn(size(performance_c1_d1_post)) * jitter, ...
    performance_c1_d1_post, 'filled', 'MarkerFaceColor', [0 0 1], 'MarkerFaceAlpha', 0.6, 'SizeData', 70);
scatter(2 * ones(size(performance_c1_d2_post)) + randn(size(performance_c1_d2_post)) * jitter, ...
    performance_c1_d2_post, 'filled', 'MarkerFaceColor', [0 0 1], 'MarkerFaceAlpha', 0.6, 'SizeData', 70);
scatter(3 * ones(size(performance_c1_d3_post)) + randn(size(performance_c1_d3_post)) * jitter, ...
    performance_c1_d3_post, 'filled', 'MarkerFaceColor', [0 0 1], 'MarkerFaceAlpha', 0.6, 'SizeData', 70);

% Error bars for mean and SEM for test group (t1)
h_t1 = errorbar(1:3, mean_t1_post, sem_t1_post, '-o', 'LineWidth', 2, 'MarkerSize', 10, ...
    'MarkerEdgeColor', 'none', 'MarkerFaceColor', [1 0.5 0], 'Color', [1 0.5 0]);

% Error bars for mean and SEM for control group (c1)
h_c1 = errorbar(1:3, mean_c1_post, sem_c1_post, '-o', 'LineWidth', 2, 'MarkerSize', 10, ...
    'MarkerEdgeColor', 'none', 'MarkerFaceColor', [0 0 1], 'Color', [0 0 1]);

% Set x-axis labels and title
set(gca, 'XTick', 1:3, 'XTickLabel', {'d1 post', 'd2 post', 'd3 post'}, 'FontSize', 12, 'FontWeight', 'bold');
xlabel('Day', 'FontSize', 14, 'FontWeight', 'bold');
ylabel('Performance Index', 'FontSize', 14, 'FontWeight', 'bold');
title('Performance Comparison of Test (t1) vs Control (c1) Across Days (Post)', 'FontSize', 16, 'FontWeight', 'bold');

% Add legend bound to the group summary curves
legend([h_t1, h_c1], {'Test Group (t1)', 'Control Group (c1)'}, 'Location', 'northwest');

% Display p-values on the plot
text(1.5, max([mean_t1_post, mean_c1_post]) + 0.05, sprintf('d1 post p = %.4f', p_d1_post), 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
text(2.5, max([mean_t1_post, mean_c1_post]) + 0.05, sprintf('d2 post p = %.4f', p_d2_post), 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
text(3.5, max([mean_t1_post, mean_c1_post]) + 0.05, sprintf('d3 post p = %.4f', p_d3_post), 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

hold off;
grid on;

