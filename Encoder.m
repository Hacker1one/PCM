function [PCM_signal, sps]=Encoder(quantized_signal,mp,L,scheme)
    schemes=["polar","unipolar","manchester"];
    n = log2(L);

    if mod(n,1) ~= 0
        error('L must be a power of 2');
    end
    if ~any(schemes == scheme)
    error('Scheme not supported');
    end
    dv = 2*mp / L;
   index = floor(quantized_signal / dv);
   index=index+L/2;
    index(index < 0) = 0;
    index(index > L-1) = L-1;
    binary_words = de2bi(index, n, 'left-msb');
    bitstream = reshape(binary_words.', 1, []);
    sps=30;
    scheme=lower(scheme);
    A = 1;
    N = length(bitstream);

if scheme == "polar"
    symbols = A*(2*bitstream - 1);    
    upsampled_signal = upsample(symbols, sps);
    pulse = ones(1, sps);

elseif scheme == "unipolar"
    symbols = A*bitstream;           
    upsampled_signal = upsample(symbols, sps);
    pulse = ones(1, sps);

elseif scheme == "manchester"
    if mod(sps,2) ~= 0
        error("sps must be even for Manchester encoding");
    end

    symbols = zeros(1, 2*N);

    for k = 1:N
        if bitstream(k) == 1
            symbols(2*k-1) =  A;
            symbols(2*k)   = -A;
        else
            symbols(2*k-1) = -A;
            symbols(2*k)   =  A;
        end
    end

    upsampled_signal = upsample(symbols, sps/2);
    pulse = -ones(1, sps/2);

else
    error("Unknown line coding scheme");
end


    PCM_signal=conv(upsampled_signal,pulse,"same");
end