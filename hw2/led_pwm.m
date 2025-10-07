% An example for fun. This will adjust the brightness of the LED.

pkg load instrument-control
ar = arduino();

v = [];
i = [];

while true
  x = 0.0;
  for i = 1:50
    writePWMVoltage(ar, 'D6', x);
    x = x + 0.1;
  endfor
  for i = 1:50
    writePWMVoltage(ar, 'D6', x);
    x = x - 0.1;
  endfor
endwhile
