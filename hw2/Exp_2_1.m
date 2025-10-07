ar = arduino();
vsource = 2.0;
writePWMVoltage(ar, 'D6', vsource);
vS = 0.0;
vR = 0.0;
N  = 1000;
printf("start\n");
for i = 1:N
    v1 = readVoltage(ar, 'A5'); % vS = voltage from source
    v2 = readVoltage(ar, 'A0'); % vR = branch voltage across resistor
    vS += v1;
    vR += v2;
    % pause(0.005);
    printf("\r %d",i);
endfor

printf("END\n")
printf("votage source: %d, measured voltage: %d\n", vS/N, vR/N)
