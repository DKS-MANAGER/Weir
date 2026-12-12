function plot_2d_vamonos_maps()
% PLOT_2D_VAMONOS_MAPS Generate 300-DPI 2D experimental water-surface contour maps
%   for 4 representative VAMONOS Campaign 3 geometries (central span ~48-450 mm).
    setup_project();
    baseDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), ...
        '02_Data', 'VAMONOS', 'Processed_data', 'Processed_data');
    outDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), '09_Results', 'figures');

    cases = { ...
        'Weir3-Rect\W3Test1_Result.txt',    'Weir 3: Rect (Free)'; ...
        'Weir4-RectSlope\W4Test1_Result.txt','Weir 4: RectSlope (Free)'; ...
        'Weir1-Duckbill\W1Test1_Result.txt', 'Weir 1: Duckbill (Free)'; ...
        'Weir6-Diag45\W6Test1_Result.txt',   'Weir 6: Diag 45 deg (Free)' ...
    };

    fig = figure('Visible', 'off', 'Position', [100, 100, 1100, 750]);
    for k = 1:4
        t = read_vamonos_data(fullfile(baseDir, cases{k, 1}));
        [Xq, Yq] = meshgrid(linspace(0.05, 0.45, 40), linspace(0.02, 1.14, 60));
        Zq = griddata(t.y_trans_m, t.x_long_m, t.z_mean_m * 1000, Xq, Yq, 'linear');

        subplot(2, 2, k);
        contourf(Yq, Xq, Zq, 16, 'LineColor', 'none');
        colorbar; colormap(turbo);
        xlabel('Longitudinal Y_{raw} (m, 0=Downstream)');
        ylabel('Transverse X_{raw} (m)');
        title(sprintf('%s | CV_y = %.4f (Std = %.1f mm)', ...
            cases{k, 2}, mean(t.CV_y), mean(t.z_sec_std_m)*1000), 'FontSize', 10);
    end

    exportgraphics(fig, fullfile(outDir, 'fig_2d_vamonos_maps.png'), 'Resolution', 300);
    close(fig);
    fprintf('Saved 300-DPI 2D VAMONOS maps to fig_2d_vamonos_maps.png\n');
end
