function test = read_vamonos_data(filepath)
% READ_VAMONOS_DATA Parse a VAMONOS Processed_data W*Test*_Result.txt file.
%   test = read_vamonos_data(filepath)
%   Returns struct with:
%     title, Q_m3s, Y0_level_m, x_trans_m, y_long_m, z_mean_m,
%     y_sec_m, z_sec_mean_m, z_sec_std_m, CV_y

    fid = fopen(filepath, 'r');
    if fid < 0
        error('read_vamonos_data:FileNotFound', 'Cannot open %s', filepath);
    end
    cleanup = onCleanup(@() fclose(fid));

    fgetl(fid); % RESULT DATA
    test.title = strtrim(fgetl(fid));
    fgetl(fid); % blank
    lineQ = fgetl(fid);
    tokQ = regexp(lineQ, ':\s*([\d\.]+)', 'tokens', 'once');
    test.Q_m3s = str2double(tokQ{1}) / 1000.0; % L/s -> m^3/s

    lineY0 = fgetl(fid);
    tokY0 = regexp(lineY0, ':\s*([\d\.]+)', 'tokens', 'once');
    test.Y0_level_m = str2double(tokY0{1}) / 1000.0; % mm -> m

    fgetl(fid); % blank
    fgetl(fid); % header

    raw = textscan(fid, '%f%f%f%f%f%f%f', 'Delimiter', ',');
    test.x_long_m  = raw{2} / 1000.0;
    test.y_trans_m = raw{3} / 1000.0;
    test.z_mean_m  = raw{4} / 1000.0;

    % Group by longitudinal section (rounded to 2 cm) for 1D averaging & CV_y
    x_round = round(test.x_long_m / 0.02) * 0.02;
    [x_sec, ~, ic] = unique(x_round);
    nSec = numel(x_sec);
    z_sec_mean = zeros(nSec, 1);
    z_sec_std  = zeros(nSec, 1);
    for k = 1:nSec
        vals = test.z_mean_m(ic == k);
        z_sec_mean(k) = mean(vals);
        z_sec_std(k)  = std(vals);
    end
    test.y_sec_m      = x_sec;
    test.z_sec_mean_m = z_sec_mean;
    test.z_sec_std_m  = z_sec_std;
    test.CV_y         = z_sec_std ./ max(z_sec_mean, 1e-6);
end
