% Generate triangle wave signal
% Inputs:
%   t - time vector
%   T - period
%   A - amplitude
% Output:
%   x - triangle wave signal

function x = triangleSignal(t, T, A)
    f = 1/T;
    x = A * sawtooth(2*pi*f*t, 0.5);
end