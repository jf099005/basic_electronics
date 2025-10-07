## 2-1
The Voltage between $A$ and $B$ is $V_{th} = 3\times \frac{20}{10+20}=2$,
and the equivalent resistance between $A,B$ is $R_{th} = \frac{1}{\frac 1{10}+\frac 1{20}}=\frac{20}{3}$


now, concat $A,B$ with a resistance of $7k\Omega$ in the original circuit, then the equivalent ressitance of $20k\Omega,7\Omega$ is $\frac{140}{27}\simeq 5.2$
therefore, the branch voltage will be $\frac{\frac{140}{27}\times 3}{\frac{140}{27} + 10}=\frac{140\times 3}{140+270}=\frac{42}{41}\simeq 1.02$

now we calculate the case of $C_T$

the branch voltage will be $\frac{7\times 2}{7+\frac{20}{3}}=\frac{42}{21+20}=\frac{41}{42}\simeq 0.97 \simeq 1.02$


## 2.3 - A
如影片所示，實驗使用led_iv_planA.m腳本，僅更改係數，與原係數不同細項如下
- 電阻: $10k\Omega$

迴路連接方式為單一簡單迴路，因此僅以文字示範：
- $5V$ source $\to 10k\Omega$ resistor $\to$ (A0 sensor) $\to 10k\Omega$ potentialmeter $\to$ (A5 sensor) $\to$ red LED $\to$ GND

腳本中透過下列方式獲得各項數值
- $v_R:=$電阻電位差，透過$I=\frac{V}{R}$求得過電阻電流大小，並由KCL得知整個迴路電流大小皆相同，因此其也為LED之電流
- 
使用 vsource - (voltage measured at $A5$) 即為 LED電壓。

實驗測試結果如下

#### 10kO
![alt text](image.png)

原先猜測是否是因為電阻過大導致曲線不如預期，因此改用$1k\Omega$重新測試，結果如下。

#### 1kO
![alt text](image-1.png)

同樣是漸減曲線，推測造成與預期有差異的原因可以是其他因素，或上述曲線即為原圖中垂直部份，因此推測平滑部份需要極低電壓才能造成，因此也需要極高的電阻值，因此較難測量。




## 2.3 - B
首先，我們不使用電容直接進行實驗，結果如下

## without capacitor
![alt text](image-2.png)

由於PWN是透過高頻切換$5V\to 0V$，達成特定平均電壓的方式輸出電壓，因此圖上只出現$5V,0V$兩點。
若加上330V電容，由於電容會在5V時充電，0V時放電，因此在各時段的輸出電壓即為該時段平均電壓，使得實驗可如預期進行。

然而330uF電容損毀，因此無法進行含電容實驗。