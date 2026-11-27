clear;
clc;
close all;

% z平面零极点分布和三维幅度特性图
%
a=[1, 0.3, 0, 0, 0];b=[2, 0, 4, 0, -2];  % 分子分母系数向量
z=roots(b),p=roots(a)
figure(1)
zplane(b,a)                   % 画出零极点分布图
set(gcf,'color','w');
[X,Y] = meshgrid([-2:0.05:2]+0.001,[-2:0.05:2]+0.001);% 设置z平面自变量矩阵
H=polyval(b,X+j*Y)./polyval(a,X+j*Y);    % 求全z平面上的H(z)
figure(2)
mesh(Y,X,20*log10(abs(H)))    % 画出z平面幅度特性的三维图
set(gcf,'color','w');         % 置图形背景色为白