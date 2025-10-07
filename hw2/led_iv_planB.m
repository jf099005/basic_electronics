
%% Run the following two commands once at the beginning of your arduino experiment
%
% pkg load arduino
% arduinosetup
%

pkg load instrument-control
ar = arduino();

v = [];
i = [];
r = 1000.0; % update this to meet your configuration
vsource = 5.0; % update this to meet your configuration

for j = 1:50
  writePWMVoltage(ar, 'D6', vsource);
  pause(0.03);
  for x = 1:5
    vS = readVoltage(ar, 'A5'); % vS = voltage from source
    vR = readVoltage(ar, 'A0'); % vR = branch voltage across resistor
    i = [i; (vR)/r*1000.0];
    v = [v; vS-vR];
    pause(0.01);
  endfor
  vsource = vsource - 0.1;
endfor

scatter(v,i);
xlabel("V");
ylabel("mA");
axis([0 6 0 15]);
% You may use the following command to save data for future use:
% save filename var1 var2 var3 ...
% For example, the following will save variables v and i to resultCapacitor.mat:
% save resultCapacitor.mat v i
