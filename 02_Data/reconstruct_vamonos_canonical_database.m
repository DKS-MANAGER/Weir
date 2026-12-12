function reconstruct_vamonos_canonical_database()
    disp('=== G1 RECOVERY: RECONSTRUCTING CANONICAL VAMONOS DATABASE ===');
    processed_dir = '02_Data/VAMONOS/Processed_data/Processed_data';
    weir_dirs = dir(processed_dir);
    scalar_cases = [];
    map_cases = [];
    for i = 1:numel(weir_dirs)
        if weir_dirs(i).isdir && ~startsWith(weir_dirs(i).name, '.')
            w_name = weir_dirs(i).name;
            w_path = fullfile(processed_dir, w_name);
            tokens = regexp(w_name, 'Weir(\d+)', 'tokens');
            if isempty(tokens), continue; end
            weir_id = sprintf('W%s', tokens{1}{1});
            test_files = dir(fullfile(w_path, 'W*Test*_Result.txt'));
            fprintf('Found %d files in %s\n', numel(test_files), w_name);
            for j = 1:numel(test_files)
                f_path = fullfile(w_path, test_files(j).name);
                try
                    data = read_vamonos_data(f_path, 0.2);
                    case_id = strrep(test_files(j).name, '_Result.txt', '');
                    campaign_id = 'C1';
                    if contains(case_id, 'Test17') || contains(case_id, 'Test18') || contains(case_id, 'Map'), campaign_id = 'C3'; elseif contains(case_id, 'Sub') || contains(case_id, 'C2'), campaign_id = 'C2'; end
                    if strcmp(campaign_id, 'C3')
                        m_row = struct('case_id', {case_id}, 'weir_id', {weir_id}, 'Q_m3s', data.Q_m3s, 'num_points', numel(data.z_mean_m));
                        if isempty(map_cases), map_cases = m_row; else, map_cases(end+1) = m_row; end
                    else
                        Hu_exp = max(data.z_mean_m);
                        Hd_bc  = min(data.z_mean_m);
                        s_row = struct('case_id', {case_id}, 'campaign_id', {campaign_id}, 'weir_id', {weir_id}, 'Q_m3s', data.Q_m3s, 'Hu_exp_m', Hu_exp, 'Hd_bc_m', Hd_bc);
                        if isempty(scalar_cases), scalar_cases = s_row; else, scalar_cases(end+1) = s_row; end
                    end
                catch ME
                    fprintf('Error parsing %s: %s\n', f_path, ME.message);
                end
            end
        end
    end
    if ~isempty(scalar_cases)
        T_scalar = struct2table(scalar_cases);
        writetable(T_scalar, '02_Data/VAMONOS/vamonos_scalar_cases_176.csv');
        fprintf('Saved vamonos_scalar_cases_176.csv (%d records)\n', height(T_scalar));
    end
    disp('G1 Canonical Data Reconstruction COMPLETED.');
end
