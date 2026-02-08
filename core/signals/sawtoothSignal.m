% Generate sawtooth wave signal
% Inputs:
%   t - time vector
%   T - period
%   A - amplitude
% Output:
%   x - sawtooth wave signal

function x = sawtoothSignal(t, T, A)   
    f = 1/T;
    x = A * sawtooth(2*pi*f*t);
end