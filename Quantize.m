function quantized_signal = Quantize(signal, mp, L, mu)

    n = log2(L);
    if mod(n,1) ~= 0
        error('L must be a power of 2');
    end

    signal = max(min(signal, mp), -mp);

    if mu ~= 0
        signal = mp * ...
            (log(1 + mu*abs(signal)/mp) / log(1 + mu)) ...
            .* sign(signal);
    end

    dv = 2*mp / L;
    % Mid-rise quantization
    index = floor(signal / dv);
    index(index < -L/2) = -L/2;
    index(index >  L/2 - 1) =  L/2 - 1;
    quantized_signal = (index + 0.5) * dv;
end
