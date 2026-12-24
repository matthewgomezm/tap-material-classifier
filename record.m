% to run, write record in the matlab workspace 
% make sure you're in the write directory for this.

% record your voice/material tap for 5 seconds
recObj = audiorecorder;
disp('Start tapping/speaking.');
recordblocking(recObj, 5);
disp('End of Recording.');

% play back the recording (commented, but can be implemented for quick
% debug)
% play(recObj);

% get data
data = getaudiodata(recObj);

% store data as a .mat file so it exists in the workspace for later
save Materialdata1 data