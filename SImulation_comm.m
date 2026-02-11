clear; clc; close all;


signal_rate = 120;
T = 1;
t = 0:1/signal_rate:(T-1/signal_rate);

fm = 10;
m = 5*cos(2*pi*fm*t);

% Simulation Parameters (Case 1) 
fs = 15;
mu = 0; 
L = 16; 
mp = 5; 
scheme = "unipolar";
M = floor(signal_rate/fs);


% --- 2. System Chain  ---
[m_sampled, B_0] = Sampler(m, signal_rate, fs);
quantized_signal = Quantize(m_sampled, mp, L, mu);
[PCM_signal, sps] = Encoder(quantized_signal, mp, L, scheme);
Decoded_signal = Decoder(PCM_signal, sps, scheme, mp, L, mu);
m_rec = ReconstructionFilter(Decoded_signal, signal_rate, M, B_0);


% Figure 1: Source vs Sampled 
figure('Name', 'Fig 1: Source vs Sampled');
plot(t, m, 'b'); hold on;
ts = 0:1/fs:(length(m_sampled)-1)/fs;
stem(ts, m_sampled, 'r', 'LineWidth', 1.5);
legend('Source Signal', 'Sampled Signal'); grid on; title('Source vs Sampled');

% Figure 2: Sampled vs Quantized 
figure('Name', 'Fig 2: Sampled vs Quantized');
stem(ts, m_sampled, 'b', 'LineWidth', 1.5); hold on;
stem(ts, quantized_signal, 'r--', 'LineWidth', 1.5);
legend('Sampled', 'Quantized'); grid on; title('Sampled vs Quantized');

% Figure 3: Encoder Output
figure('Name', 'Fig 3: Encoder Output');
t_pcm = (0:length(PCM_signal)-1)/(fs * log2(L) * sps);
plot(t_pcm, PCM_signal, 'LineWidth', 1.5);
ylim([-0.5 1.5]); grid on; title(['PCM Output: ', char(scheme)]);

% Figure 4: Source vs Destination
figure('Name', 'Fig 4: Source vs Destination');
plot(t, m, 'b', 'LineWidth', 1.5); hold on;
plot(t, m_rec, 'r--', 'LineWidth', 1.5);
legend('Original', 'Reconstructed'); grid on; xlim([0 0.2]); % Zoomed for clarity
title('Source vs Destination Output');

% Figure 5: Frequency Domain Representation
figure('Name', 'Fig 5: Frequency Analysis');
subplot(3,1,1); plot_fft(m, signal_rate, 'Source Frequency');
subplot(3,1,2); plot_fft(m_sampled, fs, 'Sampled Frequency');
subplot(3,1,3); plot_fft(m_rec, signal_rate, 'Destination Frequency')

function plot_fft(sig, fs, plot_title)
    N = length(sig);
    X = abs(fftshift(fft(sig)))/N;
    f = linspace(-fs/2, fs/2, N);
    plot(f, X); grid on; title(plot_title); xlabel('Hz'); ylabel('|M(f)|');
end

SaveAllFigures('C:\Downloads\SimulationFigures\Case4', 'png');