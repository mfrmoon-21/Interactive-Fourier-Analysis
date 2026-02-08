% Generate square wave signal
% Inputs:
%   t - time vector
%   T - period
%   A - amplitude
% Output:
%   x - square wave signal
    
function x = squareSignal(t, T, A)
    f = 1/T;
    x = A * square(2*pi*f*t);
end