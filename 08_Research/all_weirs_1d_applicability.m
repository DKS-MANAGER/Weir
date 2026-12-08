function all_weirs_1d_applicability()
% ALL_WEIRS_1D_APPLICABILITY Summarize descriptive transverse non-uniformity (CV_y)
%   and absolute transverse std (mm) across all 18 VAMONOS Campaign 3 tests (Weirs 1-9).
%   Note: Skewed/compound weirs (W1, W2, W5-W9) are NOT simulated with a single W3 barrier;
%   only symmetric W3 and W4 are used for direct 1D validation in experimental_validation.m.
    setup_project();
    baseDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), ...
        '02_Data', 'VAMONOS', 'Processed_data', 'Processed_data');
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results');

    txtFiles = dir(fullfile(baseDir, '*', 'W*Test*_Result.txt'));
    nFiles = numel(txtFiles);

    titles = cell(nFiles, 1);
    Mean_CV_y = zeros(nFiles, 1);
    Max_CV_y = zeros(nFiles, 1);
    Mean_Std_mm = zeros(nFiles, 1);

    for k = 1:nFiles
        fp = fullfile(txtFiles(k).folder, txtFiles(k).name);
        t = read_vamonos_data(fp);
        titles{k} = t.title;
        Mean_CV_y(k) = mean(t.CV_y);
        Max_CV_y(k) = max(t.CV_y);
        Mean_Std_mm(k) = mean(t.z_sec_std_m) * 1000.0;
    end

    T = table(titles, Mean_CV_y, Max_CV_y, Mean_Std_mm, ...
        'VariableNames', {'Test', 'Mean_CV_y', 'Max_CV_y', 'Mean_Transverse_Std_mm'});
    writetable(T, fullfile(outDir, 'tables', 'all_weirs_1d_applicability.csv'));
    disp(T);

    fig = figure('Visible', 'off');
    barh(1:nFiles, Mean_CV_y);
    set(gca, 'YTick', 1:nFiles, 'YTickLabel', titles, 'FontSize', 7);
    grid on;
    xlabel('Mean Transverse CV_y (-)');
    title('VAMONOS Campaign 3: Transverse Non-Uniformity (Central Span ~48-450 mm)');
    saveas(fig, fullfile(outDir, 'figures', 'fig_applicability_cv_vs_mae.png'));
    close(fig);
end
