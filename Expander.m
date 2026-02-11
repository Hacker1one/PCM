function x_expanded = Expander(y, mp, mu)
    x_expanded = mp/mu * (exp(abs(y)/mp * log(1+mu)) - 1) .* sign(y);
end