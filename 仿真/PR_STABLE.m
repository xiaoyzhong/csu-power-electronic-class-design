clc; clear; close all;

%% 1. 参数定义 (请修改为你仿真中实际使用的参数)
f0 = 1000;              % 基波频率 (Hz)
w0 = 2 * pi * f0;       % 基波角频率 (rad/s)

Kp = 0.5;               % 比例增益 (根据你的设计修改)
Kr = 100;               % 谐振增益 (根据你的设计修改)
wc = 10;        

%% 2. 建立传递函数模型
% 准PR控制器传递函数: G_PR(s) = Kp + (2*Kr*wc*s) / (s^2 + 2*wc*s + w0^2)
% 分子 num = [2*Kr*wc, 0]
% 分母 den = [1, 2*wc, w0^2]
Resonant_Part = tf([2*Kr*wc, 0], [1, 2*wc, w0^2]); 
G_PR = Kp + Resonant_Part;

% (可选) 创建一个 PI 控制器做对比
Ki = 500;
G_PI = Kp + tf([Ki], [1, 0]);

%% 3. 绘制伯德图
figure('Color', 'w'); %以此设置背景为白色，方便放入报告

% 定义绘图选项，使频率轴显示为 Hz 而不是 rad/s，更直观
opts = bodeoptions;
opts.FreqUnits = 'Hz'; 
opts.Grid = 'on'; 
opts.PhaseMatching = 'on';

% 绘制 PR 控制器
bode(G_PR, opts);
hold on;

% (可选) 绘制 PI 控制器对比线 (红色虚线)
bode(G_PI, opts); 
legend('PR 控制器', 'PI 控制器'); % 如果画了对比线，取消注释这行

%% 4. 图像美化与标注
title('PR 控制器幅频与相频特性 (准PR)');
xlim([100, 10000]); % 限制X轴范围，聚焦在 1kHz 附近 (100Hz - 10kHz)

% 在图上特别标注出 1kHz 的位置 (为了报告更直观)
% 获取当前轴的句柄
h = gcrb; 
% 你也可以手动在图窗里用鼠标点击 Data Tips 来显示数值