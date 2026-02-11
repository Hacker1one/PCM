function [y,B_0]= Sampler(signal,signal_rate,fs)
[signal_bandlimited ,B_0]=antiAlisaingFilter(signal,signal_rate);
downsamplingFactor=floor(signal_rate/fs);
m_sampled=downsample(signal_bandlimited,downsamplingFactor);
y=m_sampled;
    


end
