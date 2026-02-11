function [bandlimited_signal ,B_0]=antiAlisaingFilter(signal,signal_rate)
B_0=10;
bandlimited_signal=lowpass(signal,B_0,signal_rate);
end