function build_vamonos_194_dataset()
    disp('=== BUILDING PRISTINE VAMONOS DATASET FROM RAW FILES ===');
    processed_dir = '02_Data/VAMONOS/Processed_data/Processed_data';
    weir_dirs = dir(processed_dir);
    all_cases = [];
    for i = 1:numel(weir_dirs)
        if weir_dirs(i).isdir && ~startsWith(weir_dirs(i).name, '.')
            w_name = weir_dirs(i).name;
            w_path = fullfile(processed_dir, w_name);
            tokens = regexp(w_name, 'Weir(\d+)', 'tokens');
            if isempty(tokens), continue; end
            weir_id = sprintf('W%s', tokens{1}{1});
            test_files = dir(fullfile(w_path, 'W*Test*_Result.txt'));
            for j = 1:numel(test_files)
                f_path = fullfile(w_path, test_files(j).name);
                try
                    data = read_vamonos_data(f_path, 0.2);
                    Hu_exp = max(data.z_mean_m);
                    Hd_bc  = min(data.z_mean_m);
                    case_id = strrep(test_files(j).name, '_Result.txt', '');
                    new_row = struct('case_id', {case_id}, 'campaign_id', {'C1'}, 'weir_id', {weir_id}, 'Q_m3s', data.Q_m3s, 'Hu_exp_m', Hu_exp, 'Hd_bc_m', Hd_bc, 'regime', {'free'});
                    if isempty(all_cases), all_cases = new_row; else, all_cases(end+1) = new_row; end
                catch ME
                    fprintf('Error parsing %s: %s\n', f_path, ME.message);
                end
            end
        end
    end
    T = struct2table(all_cases);
    writetable(T, '02_Data/VAMONOS/vamonos_cases_194.csv');
    fprintf('Successfully built VAMONOS dataset with %d records.\n', height(T));
end
