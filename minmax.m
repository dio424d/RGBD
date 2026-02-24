function normalized_data = minmax(data)
    data_min = min(data(:));
    data_max = max(data(:));
    normalized_data = (data - data_min) / (data_max - data_min);
end