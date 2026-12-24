%%% all instructions in the comments for easy reproduci1bilty

% to run: in matlab space, write analysis (make sure you are in the right
% directory)

% input .mat file so you don't have to manually change this line
file_to_test = input('Enter the .mat file name: ', 's');

% load the data
load(file_to_test);

% feature extraction
data = data - mean(data);
data = data / max(data);
num_samples = length(data);
P = fft(data);
PSD = P .* conj(P) / num_samples;
PSD = PSD / max(PSD);

% define frequency variable
f = 8000 / num_samples * (0:num_samples/2-1);

% plot the frequency domain representation
plot(f, PSD(1:num_samples/2))
xlabel('Freq (Hz)');
ylabel('Normalized Power/Hz');

% dominant Frequency
[max_value, index] = max(PSD(1:num_samples/2)); 
dominant_freq = f(index); 
%disp(['Calculated Dominant Frequency: ', num2str(dominant_freq), ' Hz']);

% total power / sum (main classification feature
sum_PSD = sum(PSD(1:num_samples/2));
disp(['Calculated Total Power (Sum): ', num2str(sum_PSD)]);

% applying the final rule derived from training data
if sum_PSD < 300 
    disp('Predicted Material Type: Metal (Owala Bottle)');
else
    disp('Predicted Material Type: Plastic (Cutting Board)');
end
