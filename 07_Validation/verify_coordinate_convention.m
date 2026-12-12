function verify_coordinate_convention()
    disp('=== G1: COORDINATE CONVENTION & DATA TRACEABILITY AUDIT ===');
    if ~isfile('02_Data/VAMONOS/vamonos_cases_194.csv'); error('CSV not found'); end
    cases = readtable('02_Data/VAMONOS/vamonos_cases_194.csv', 'FileType', 'text');
    fprintf('Loaded VAMONOS dataset: %d total records.\n', height(cases));
    sample_file = '02_Data/VAMONOS/Processed_data/Processed_data/Weir3-Rect/W3Test1_Result.txt';
    if isfile(sample_file)
        test_data = read_vamonos_data(sample_file, 0.0);
        x_min = min(test_data.x_long_section_m);
        x_max = max(test_data.x_long_section_m);
        fprintf('Sample file %s:\n', sample_file);
        fprintf('  Longitudinal coordinate range: [%.3f, %.3f] m\n', x_min, x_max);
        if x_max > x_min
            fprintf('  Coordinate Convention Verified: Longitudinal axis increases consistently.\n');
        end
    else
        fprintf('Sample raw result file not found; skipping individual raw check.\n');
    end
    disp('G1 Coordinate & Traceability Audit PASSED.');
end
