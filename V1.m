
clear;
clc;
close all;

%% 第一部分：Z反变换

% 定义分子和分母系数
b = 1;
a = poly([0.9 0.9 -0.7]);

disp('分母系数 a：');
disp(a);

%% 方法一：部分分式法 residuez

[r,p,k] = residuez(b,a);

disp('留数 r：');
disp(r);

disp('极点 p：');
disp(p);

disp('直接项 k：');
disp(k);

% 计算前8个时域序列
n = 0:7;

% 两个重复极点为0.9，另一个极点为-0.7
x1 = (r(1)+r(2)).*p(1).^n ...
     + r(2).*n.*p(2).^n ...
     + r(3).*p(3).^n;

disp('部分分式法得到的 x(n)：');
disp(x1);

%% 方法二：脉冲响应法 impz

[h,t] = impz(b,a,8);

disp('impz得到的脉冲响应：');
disp(h.');

%% 方法三：长除法 deconv

x2 = deconv([b,zeros(1,10)],a);

disp('长除法得到的 x(n)：');
disp(x2);

