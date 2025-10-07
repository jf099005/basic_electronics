
%% Run the following two commands once at the beginning of your arduino experiment
%
% pkg load arduino
% arduinosetup
%

clear v i

pkg load instrument-control
ar = arduino();

v = [];
i = [];
r = 10000; % update this to meet your configuration
vsource = 5.0; % update this to meet your configuration

for x = 1:100
  vR = readVoltage(ar, 'A0'); % vR = branch voltage across resistor
  i = [i; (vR)/r*1000.0];
  vT = readVoltage(ar, 'A5'); % vT = branch voltage across potentiometer and resistor
  v = [v; vsource-vT];
  pause(0.01);
endfor

scatter(v,i);
xlabel("V");
ylabel("mA");
