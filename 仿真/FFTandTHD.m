% 假设你的 timeseries 对象名为 u。
% 确保在运行此代码前，你的工作空间中存在一个名为 'u' 的 timeseries 对象。

% --- 1. 数据准备与采样频率计算 ---
fprintf('--- 1. 数据准备 ---\n');

% 提取数据和时间向量

% signal_data = u.Data(:); % 提取数据，并确保为列向量
% time_vec = u.Time;
% N = length(signal_data); % 样本点总数

signal_data = i.Data(:); % 提取数据，并确保为列向量
time_vec = i.Time;
N = length(signal_data); % 样本点总数

% 计算采样频率 (Fs)
% 假设时间是均匀采样的
time_step = mean(diff(time_vec)); % 平均采样间隔
Fs = 1 / time_step; % 采样频率 Fs

fprintf('样本点总数 (N): %d\n', N);
fprintf('采样频率 (Fs): %.2f Hz\n', Fs);

% --- 2. 执行 FFT 并计算幅度谱 ---

% 计算 FFT
Y = fft(signal_data);

% 计算单边幅度谱 P1
P2 = abs(Y / N);
P1 = P2(1:floor(N/2)+1);
P1(2:end-1) = 2 * P1(2:end-1); % 非直流和奈奎斯特频率的幅度需乘以2

% 创建频率向量 f
f = Fs * (0:floor(N/2))' / N;

fprintf('--- 2. FFT 计算完成 ---\n');

% --- 3. 绘制频谱图 ---
figure;
plot(f, P1);
title('信号单边幅度频谱图');
xlabel('频率 (Hz)');
ylabel('幅度 (Amplitude)');
xlim([0, Fs/2]); % 限制X轴显示到奈奎斯特频率
grid on;

fprintf('--- 3. 频谱图绘制完成 ---\n');
% 

% --- 4. 计算 THD (总谐波失真) ---
fprintf('--- 4. THD 计算 ---\n');

% 识别基波频率
[max_amp, fundamental_idx] = max(P1); % 找到最大幅度及其索引
f1 = f(fundamental_idx); % 基波频率

% 如果 f1 非常接近 0 (即直流分量最大), 那么需要排除它
if f1 < 1 % 假设基波频率不会低于 1 Hz
    % 排除直流分量 (索引 1) 重新寻找最大值
    P1_noDC = P1;
    P1_noDC(1) = 0; 
    [max_amp, fundamental_idx] = max(P1_noDC); 
    f1 = f(fundamental_idx);
end

% 获取基波有效值 (RMS): V = A / sqrt(2)
A1 = max_amp;
V1 = A1 / sqrt(2); % 基波有效值

% 设置最大谐波次数 H (例如，分析到第 50 次谐波)
H = 50; 
Harmonic_RMS_Sq_Sum = 0; % 谐波有效值平方和

for h = 2:H % 从第二次谐波开始
    fh = h * f1; % 谐波频率
    
    if fh >= Fs/2 % 谐波频率超过奈奎斯特频率，停止计算
        break;
    end
    
    % 找到最接近谐波频率的频率点索引
    [~, harmonic_idx] = min(abs(f - fh));
    
    Ah = P1(harmonic_idx); % 谐波幅度
    Vh = Ah / sqrt(2); % 谐波有效值 (RMS)
    
    Harmonic_RMS_Sq_Sum = Harmonic_RMS_Sq_Sum + Vh^2;
end

% 计算 THD
THD = sqrt(Harmonic_RMS_Sq_Sum) / V1;
THD_percent = THD * 100;

% --- 5. 输出结论 ---
fprintf('\n========================\n');
fprintf('       分析结论\n');
fprintf('========================\n');
fprintf('1. 基波频率 (f1): **%.2f Hz**\n', f1);
fprintf('2. 基波有效值 (V1): **%.4f**\n', V1);
fprintf('3. 总谐波失真 (THD): **%.2f%%**\n', THD_percent);
fprintf('========================\n');