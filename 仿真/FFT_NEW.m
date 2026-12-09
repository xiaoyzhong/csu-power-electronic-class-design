%% === 单相全桥逆变电路 FFT 谐波分析脚本  ===
clc; 
% 1. 参数设置
Fundamental_Freq = 1000;    % 基波频率 (Hz)
Analysis_Cycles = 10;       % 分析的周期数
Start_Time = 0.0001;          % 稳态开始时间 (s)

% 2. 数据获取与清洗 (Robust Data Fetching)
try
    % 获取数据对象 (确保 Simulink 中 To Workspace 变量名为 V_out_sim)
    data_obj = evalin('base', 'V_out_sim1'); 
    
    % 提取 Time 和 Data
    if isa(data_obj, 'timeseries')
        t_raw = data_obj.Time;
        v_raw = data_obj.Data;
    elseif isstruct(data_obj)
        t_raw = data_obj.time;
        v_raw = data_obj.signals.values;
    else
        error('数据格式错误，请在 Simulink To Workspace 中选择 "Timeseries" 或 "Structure with time"');
    end
    
    % === 核心修复：强制对齐数据维度 ===
    v_raw = squeeze(v_raw);     % 去除多余维度
    t_raw = double(t_raw(:));   % 强制转为列向量
    v_raw = double(v_raw(:));   % 强制转为列向量
    
    % 检查长度
    if length(t_raw) ~= length(v_raw)
        % 有时最后多一个点或少一个点，截取最短的
        min_len = min(length(t_raw), length(v_raw));
        t_raw = t_raw(1:min_len);
        v_raw = v_raw(1:min_len);
        warning('时间与数据长度不一致，已自动截断对齐。');
    end
catch ME
    error(['错误：无法读取数据。请运行 Simulink 仿真，并确认 To Workspace 变量名为 V_out_sim。\n详细错误: ' ME.message]);
end

% 3. 数据重采样 (插值)
Fs = 100000;                % 采样频率 100kHz
Ts = 1/Fs;
T_period = 1/Fundamental_Freq;

EndTime = t_raw(end);
if (Start_Time + Analysis_Cycles*T_period) > EndTime
    Real_Cycles = floor((EndTime - Start_Time)/T_period);
    warning(['仿真时间不足，分析周期调整为 ' num2str(Real_Cycles)]);
else
    Real_Cycles = Analysis_Cycles;
end

% 生成标准时间轴
t_interp = Start_Time : Ts : (Start_Time + Real_Cycles*T_period - Ts); 
% 插值 (现在 t_raw 和 v_raw 肯定是同维度的列向量了，interp1 不会报错)
v_interp = interp1(t_raw, v_raw, t_interp, 'linear'); 

% 4. FFT 变换
L = length(v_interp);
Y = fft(v_interp);
P2 = abs(Y/L);
P1 = P2(1:floor(L/2)+1);
P1(2:end-1) = 2*P1(2:end-1);
f = Fs*(0:(floor(L/2)))/L;

% 5. 提取数据
[~, idx_fund] = min(abs(f - Fundamental_Freq));
V_fund = P1(idx_fund);
Harmonic_Order = [3, 5, 7, 9, 11, 13, 15];
V_harmonics = zeros(size(Harmonic_Order));
for i = 1:length(Harmonic_Order)
    target_f = Harmonic_Order(i) * Fundamental_Freq;
    [~, idx] = min(abs(f - target_f));
    V_harmonics(i) = P1(idx);
end

% 计算 THD
THD_val = sqrt(sum(V_harmonics.^2)) / V_fund * 100;

% 6. 打印结果
fprintf('\n================ FFT 分析结果 ================\n');
fprintf('基波频率: %.1f Hz\n', f(idx_fund));
fprintf('基波幅值: %.2f V\n', V_fund);
fprintf('总谐波失真 (THD): %.2f%%\n', THD_val);
fprintf('---------------------------------------------\n');
for i = 1:length(Harmonic_Order)
    ratio = (V_harmonics(i) / V_fund) * 100;
    fprintf('%2d 次谐波: %6.2f V | %5.2f%%\n', Harmonic_Order(i), V_harmonics(i), ratio);
end
fprintf('=============================================\n');

% 7. 绘图
figure('Color','w','Position',[300 300 700 500]);
subplot(2,1,1);
plot(t_interp*1000, v_interp, 'b', 'LineWidth', 1.2);
xlabel('Time (ms)'); ylabel('Voltage (V)'); title('Analyzed Waveform'); grid on;
xlim([Start_Time*1000, (Start_Time+2*T_period)*1000]); 

subplot(2,1,2);
bar_x = [1, Harmonic_Order]; 
bar_y = [100, (V_harmonics / V_fund * 100)];
b = bar(bar_x, bar_y); b.FaceColor = [0.2, 0.4, 0.8];
xlabel('Harmonic Order'); ylabel('Magnitude (%)'); 
title(['Spectrum (THD = ' num2str(THD_val,'%.2f') '%)']);
grid on; set(gca, 'XTick', bar_x);

%% === 补充绘图：科研级频谱分析图 (Spectrum Plot) ===
% 请确保你已经运行了之前的 FFT 分析脚本，工作区里有 f 和 P1 变量

if ~exist('f', 'var') || ~exist('P1', 'var')
    error('请先运行之前的 FFT 分析脚本，生成数据后再运行此绘图代码！');
end

% 1. 创建画布
figure('Color','w','Position',[200 200 900 400]);

% 2. 绘制频谱 (Stem Plot - 火柴杆图，这是标准的频谱表示法)
hStem = stem(f, P1, 'BaseValue', 0);

% 3. 美化线条样式
hStem.Color = [0 0.4470 0.7410];      % 经典的 MATLAB 蓝
hStem.LineWidth = 1.2;                % 线宽
hStem.MarkerFaceColor = [0 0.4470 0.7410]; 
hStem.MarkerSize = 4;

% 4. 坐标轴设置
% 只显示前 20 次谐波的范围 (对于 1kHz 基波，显示到 20kHz)
Max_Order_To_Show = 20; 
xlim([0, Max_Order_To_Show * Fundamental_Freq]); 
ylim([0, 1.1 * V_fund]); % Y轴稍微高一点，留出标注空间

% 5. 自动标注关键谐波 (基波, 3, 5, 7, 9...)
hold on;
Annotate_Orders = [1, 3, 5, 7, 9, 11]; % 想标出哪几次谐波
for i = 1:length(Annotate_Orders)
    order = Annotate_Orders(i);
    freq_val = order * Fundamental_Freq;
    
    % 在频谱中找到对应的幅值
    [~, idx] = min(abs(f - freq_val));
    mag_val = P1(idx);
    
    % 添加文字标注 (比如 "1st", "3rd")
    if mag_val > 1 % 只标注幅值大于1V的，避免标到噪声上
        text(freq_val, mag_val + 5, ... % 位置在峰值上方一点
             sprintf('%d^{th}', order), ...
             'HorizontalAlignment', 'center', ...
             'FontSize', 9, 'FontWeight', 'bold', 'Color', [0.2 0.2 0.2]);
    end
end

% 6. 标注 THD 信息框
dim = [0.75 0.75 0.15 0.15]; % 文本框位置
str = {['THD = ' num2str(THD_val, '%.2f') '%'], ...
       ['Fund = ' num2str(V_fund, '%.1f') ' V']};
annotation('textbox', dim, 'String', str, 'FitBoxToText', 'on', ...
           'BackgroundColor', 'white', 'EdgeColor', 'black');

% 7. 标题与标签
title(['Output Voltage Spectrum (f_{fund} = ' num2str(Fundamental_Freq) ' Hz)']);
xlabel('Frequency (Hz)');
ylabel('Amplitude (V)');
grid on;

% 设置 X 轴刻度，使其对齐谐波频率
xticks(0 : (2*Fundamental_Freq) : (Max_Order_To_Show * Fundamental_Freq));
set(gca, 'FontSize', 10);