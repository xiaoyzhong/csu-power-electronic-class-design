# 电力电子技术课程设计

本仓库收录电力电子技术课程设计资料，包括 20 个按电路或控制方法命名的仿真主题包，以及一套 MOSFET 单相桥式逆变器设计资料。主题包内附仿真模型和设计报告，部分方案还附波形、计算脚本或器件资料。

## 单相桥式逆变器

主项目涵盖 MOSFET 全桥、IR2110 驱动、过压与过流保护，以及方波、SPWM 和比例谐振（PR）控制的仿真比较。报告记录了元件选型、模型假设及谐波分析方法。

| 资料 | 内容 |
| --- | --- |
| [设计报告](MOSFET%E5%8D%95%E7%9B%B8%E6%A1%A5%E5%BC%8F%E9%80%86%E5%8F%98%E7%94%B5%E8%B7%AF%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BC%98%E5%8C%96.docx) | 主电路、驱动与保护、仿真结果和 THD 分析 |
| [Simulink 模型](%E4%BB%BF%E7%9C%9F/) | 基础模型、PWM 控制、驱动保护及考虑器件特性的模型 |
| [PSpice 工程](%E4%BB%BF%E7%9C%9F/PSPICE/Project1.opj) | 驱动与器件级仿真 |
| [主电路和驱动保护电路图](%E4%B8%BB%E7%94%B5%E8%B7%AF%E5%92%8C%E9%A9%B1%E5%8A%A8%E4%BF%9D%E6%8A%A4%E7%94%B5%E8%B7%AF.png) | 系统原理图 |
| [任务书与评分标准](2025%E7%94%B5%E5%8A%9B%E7%94%B5%E5%AD%90%E8%AF%BE%E8%AE%BE%E4%BB%BB%E5%8A%A1%E4%B9%A6%E5%92%8C%E8%AF%84%E5%88%86%E6%A0%87%E5%87%86.pdf) | 课程要求与验收内容 |
| [报告版式参考](Word_Template.pdf) | 封面及正文排版说明 |

## 仿真主题索引

### 整流与直流调速

- [三相全控桥式整流直流稳压电源](2302%E4%BB%BF%E7%9C%9F/%E4%B8%89%E7%9B%B8%E5%85%A8%E6%8E%A7%E6%A1%A5%E5%BC%8F%E6%95%B4%E6%B5%81%E7%9B%B4%E6%B5%81%E7%A8%B3%E5%8E%8B%E7%94%B5%E6%BA%90.zip)
- [三相全控桥式晶闸管直流电动机调速](2302%E4%BB%BF%E7%9C%9F/%E4%B8%89%E7%9B%B8%E5%85%A8%E6%8E%A7%E6%A1%A5%E5%BC%8F%E6%99%B6%E9%97%B8%E7%AE%A1%E7%9B%B4%E6%B5%81%E7%94%B5%E5%8A%A8%E6%9C%BA%E8%B0%83%E9%80%9F.zip)
- [不可逆调速系统的三相可控直流电源](2302%E4%BB%BF%E7%9C%9F/%E4%B8%8D%E5%8F%AF%E9%80%86%E8%B0%83%E9%80%9F%E7%B3%BB%E7%BB%9F%E7%9A%84%E4%B8%89%E7%9B%B8%E5%8F%AF%E6%8E%A7%E7%9B%B4%E6%B5%81%E7%94%B5%E6%BA%90.zip)
- [单相全控桥式晶闸管整流（反电动势与电阻负载）](2302%E4%BB%BF%E7%9C%9F/%E5%8D%95%E7%9B%B8%E5%85%A8%E6%8E%A7%E6%A1%A5%E5%BC%8F%E6%99%B6%E9%97%B8%E7%AE%A1%E6%95%B4%E6%B5%81%EF%BC%88%E5%8F%8D%E7%94%B5%E5%8A%A8%E5%8A%BF%E4%B8%8E%E7%94%B5%E9%98%BB%E8%B4%9F%E8%BD%BD%EF%BC%89.zip)
- [单相全控桥式晶闸管整流（阻感负载）](2302%E4%BB%BF%E7%9C%9F/%E5%8D%95%E7%9B%B8%E5%85%A8%E6%8E%A7%E6%A1%A5%E5%BC%8F%E6%99%B6%E9%97%B8%E7%AE%A1%E6%95%B4%E6%B5%81%EF%BC%88%E9%98%BB%E6%84%9F%E8%B4%9F%E8%BD%BD%EF%BC%89.zip)
- [单相半控桥式晶闸管整流（电阻与反电动势负载）](2302%E4%BB%BF%E7%9C%9F/%E5%8D%95%E7%9B%B8%E5%8D%8A%E6%8E%A7%E6%A1%A5%E5%BC%8F%E6%99%B6%E9%97%B8%E7%AE%A1%E6%95%B4%E6%B5%81%EF%BC%88%E7%94%B5%E9%98%BB%E4%B8%8E%E5%8F%8D%E7%94%B5%E5%8A%A8%E5%8A%BF%E8%B4%9F%E8%BD%BD%EF%BC%89.zip)
- [单相半控桥式晶闸管整流（续流二极管）](2302%E4%BB%BF%E7%9C%9F/%E5%8D%95%E7%9B%B8%E5%8D%8A%E6%8E%A7%E6%A1%A5%E5%BC%8F%E6%99%B6%E9%97%B8%E7%AE%A1%E6%95%B4%E6%B5%81%EF%BC%88%E7%BB%AD%E6%B5%81%E4%BA%8C%E6%9E%81%E7%AE%A1%EF%BC%89.zip)
- [单相双半波晶闸管整流（反电动势与电阻负载）](2302%E4%BB%BF%E7%9C%9F/%E5%8D%95%E7%9B%B8%E5%8F%8C%E5%8D%8A%E6%B3%A2%E6%99%B6%E9%97%B8%E7%AE%A1%E6%95%B4%E6%B5%81%EF%BC%88%E5%8F%8D%E7%94%B5%E5%8A%A8%E5%8A%BF%E4%B8%8E%E7%94%B5%E9%98%BB%E8%B4%9F%E8%BD%BD%EF%BC%89.zip)
- [单相双半波晶闸管整流（阻感负载）](2302%E4%BB%BF%E7%9C%9F/%E5%8D%95%E7%9B%B8%E5%8F%8C%E5%8D%8A%E6%B3%A2%E6%99%B6%E9%97%B8%E7%AE%A1%E6%95%B4%E6%B5%81%EF%BC%88%E9%98%BB%E6%84%9F%E8%B4%9F%E8%BD%BD%EF%BC%89.zip)

### 逆变、变频与中频加热

- [MOSFET单相桥式逆变电路设计与优化](2302%E4%BB%BF%E7%9C%9F/MOSFET%E5%8D%95%E7%9B%B8%E6%A1%A5%E5%BC%8F%E9%80%86%E5%8F%98%E7%94%B5%E8%B7%AF%E8%AE%BE%E8%AE%A1%E4%B8%8E%E4%BC%98%E5%8C%96.zip)
- [三相电压型交直交变频器（dq闭环与谐波分析）](2302%E4%BB%BF%E7%9C%9F/%E4%B8%89%E7%9B%B8%E7%94%B5%E5%8E%8B%E5%9E%8B%E4%BA%A4%E7%9B%B4%E4%BA%A4%E5%8F%98%E9%A2%91%E5%99%A8%EF%BC%88dq%E9%97%AD%E7%8E%AF%E4%B8%8E%E8%B0%90%E6%B3%A2%E5%88%86%E6%9E%90%EF%BC%89.zip)
- [三相电压型交直交变频器（隔离变压器方案）](2302%E4%BB%BF%E7%9C%9F/%E4%B8%89%E7%9B%B8%E7%94%B5%E5%8E%8B%E5%9E%8B%E4%BA%A4%E7%9B%B4%E4%BA%A4%E5%8F%98%E9%A2%91%E5%99%A8%EF%BC%88%E9%9A%94%E7%A6%BB%E5%8F%98%E5%8E%8B%E5%99%A8%E6%96%B9%E6%A1%88%EF%BC%89.zip)
- [中频加热电源主电路](2302%E4%BB%BF%E7%9C%9F/%E4%B8%AD%E9%A2%91%E5%8A%A0%E7%83%AD%E7%94%B5%E6%BA%90%E4%B8%BB%E7%94%B5%E8%B7%AF.zip)

### 直流变换与开关电源

- [IGBT升压斩波电路（纯电阻负载与驱动保护）](2302%E4%BB%BF%E7%9C%9F/IGBT%E5%8D%87%E5%8E%8B%E6%96%A9%E6%B3%A2%E7%94%B5%E8%B7%AF%EF%BC%88%E7%BA%AF%E7%94%B5%E9%98%BB%E8%B4%9F%E8%BD%BD%E4%B8%8E%E9%A9%B1%E5%8A%A8%E4%BF%9D%E6%8A%A4%EF%BC%89.zip)
- [IGBT降压变换器（开环与闭环分析）](2302%E4%BB%BF%E7%9C%9F/IGBT%E9%99%8D%E5%8E%8B%E5%8F%98%E6%8D%A2%E5%99%A8%EF%BC%88%E5%BC%80%E7%8E%AF%E4%B8%8E%E9%97%AD%E7%8E%AF%E5%88%86%E6%9E%90%EF%BC%89.zip)
- [MOSFET降压斩波电路（LTspice与峰值电流控制）](2302%E4%BB%BF%E7%9C%9F/MOSFET%E9%99%8D%E5%8E%8B%E6%96%A9%E6%B3%A2%E7%94%B5%E8%B7%AF%EF%BC%88LTspice%E4%B8%8E%E5%B3%B0%E5%80%BC%E7%94%B5%E6%B5%81%E6%8E%A7%E5%88%B6%EF%BC%89.zip)
- [两相交错并联双向DC-DC变换器](2302%E4%BB%BF%E7%9C%9F/%E4%B8%A4%E7%9B%B8%E4%BA%A4%E9%94%99%E5%B9%B6%E8%81%94%E5%8F%8C%E5%90%91DC-DC%E5%8F%98%E6%8D%A2%E5%99%A8.zip)
- [光伏系统Boost变换器](2302%E4%BB%BF%E7%9C%9F/%E5%85%89%E4%BC%8F%E7%B3%BB%E7%BB%9FBoost%E5%8F%98%E6%8D%A2%E5%99%A8.zip)
- [直流开关电源（PWM与PID控制）](2302%E4%BB%BF%E7%9C%9F/%E7%9B%B4%E6%B5%81%E5%BC%80%E5%85%B3%E7%94%B5%E6%BA%90%EF%BC%88PWM%E4%B8%8EPID%E6%8E%A7%E5%88%B6%EF%BC%89.zip)

### 有源滤波

- [三相有源电力滤波器](2302%E4%BB%BF%E7%9C%9F/%E4%B8%89%E7%9B%B8%E6%9C%89%E6%BA%90%E7%94%B5%E5%8A%9B%E6%BB%A4%E6%B3%A2%E5%99%A8.zip)

## 打开和运行

1. 下载并完整解压所需主题包。先查看同包报告，确认输入条件、负载、触发角或控制参数。
2. 用 MATLAB/Simulink 打开 .slx 或 .mdl 模型。电力电路模型可能需要 Simscape Electrical。模型来自不同 MATLAB 版本，打开旧模型时可用 Simulink 的升级工具检查兼容性。
3. LTspice 方案从 .asc 原理图启动。PSpice 方案从 Project1.opj 打开，必要时在本机重新指定 Capture 元件库和 Model 目录中的器件模型路径。
4. 运行模型后，将待分析的信号导出到 MATLAB 基础工作区。FFT_NEW.m 读取 V_out_sim1（timeseries 或 Structure with time），FFTandTHD.m 读取 timeseries 变量 i。运行前核对基波频率和采样区间。PR_STABLE.m 使用 Control System Toolbox 绘制 PR 和 PI 控制器的频率响应。

报告中的波形和指标对应各自记载的模型与工况。修改元件参数或求解器设置后，可重新运行并对照原报告。

## 许可

仓库的 MIT 许可见 [LICENSE](LICENSE)。随附的厂商手册及器件模型保留其原有版权和许可说明。
