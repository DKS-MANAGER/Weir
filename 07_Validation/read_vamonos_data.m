function test = read_vamonos_data(filepath, zb_val)
    if nargin < 2; zb_val = 0.0; end
    fid = fopen(filepath, 'r');
    if fid < 0; error('read_vamonos_data:FileNotFound', 'Cannot open %s', filepath); end
    cleanup = onCleanup(@() fclose(fid));
    fgetl(fid);
    test.title = strtrim(fgetl(fid));
    fgetl(fid);
    lineQ = fgetl(fid);
    tokQ = regexp(lineQ, ':\s*([\\d\\.]+)' , 'tokens');
    if isempty(tokQ); test.Q_m3s = NaN; else; test.Q_m3s = str2double(tokQ{1}{1}) / 1000.0; end
    lineY0 = fgetl(fid);
    tokY0 = regexp(lineY0, ':\s*([\\d\\.]+)' , 'tokens');
    if isempty(tokY0); test.Y0_level_m = NaN; else; test.Y0_level_m = str2double(tokY0{1}{1}) / 1000.0; end
    fgetl(fid); fgetl(fid);
    raw = textscan(fid, '%f%f%f%f%f%f%f', 'Delimiter', ',');
    test.y_trans_m = raw{2} / 1000.0;
    test.x_long_m  = raw{3} / 1000.0;
    test.z_mean_m  = raw{4} / 1000.0;
    x_round = round(test.x_long_m / 0.02) * 0.02;
    [x_sec, ~, ic] = unique(x_round);
    nSec = numel(x_sec);
    z_sec_mean = zeros(nSec, 1);
    z_sec_std  = zeros(nSec, 1);
    h_bar      = zeros(nSec, 1);
    for k = 1:nSec
        vals = test.z_mean_m(ic == k);
        z_sec_mean(k) = mean(vals);
        z_sec_std(k)  = std(vals);
        h_bar(k)      = mean(vals - zb_val);
    end
    test.x_long_section_m = x_sec;
    test.z_sec_mean_m     = z_sec_mean;
    test.z_sec_std_m      = z_sec_std;
    test.h_bar_m          = h_bar;
    test.CV_y             = z_sec_std ./ max(z_sec_mean, 1e-6);
    test.I_perp_x         = z_sec_std ./ max(h_bar, 1e-6);
end
