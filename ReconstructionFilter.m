function x_rec = ReconstructionFilter(x, signal_rate, M, B0)
    x_up = upsample(x, M);  
    
    x_rec = lowpass(x_up, B0, signal_rate);
    
    x_rec = x_rec * (max(abs(x)) / max(abs(x_rec)));
end
