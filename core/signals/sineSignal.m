% Generate sine wave signal
% Inputs:
%   t - time vector
%   T - period
%   A - amplitude
% Output:
%   x - sine wave signal
    
function x = sineSignal(t, T, A)
    f = 1/T;
    x = A * sin(2*pi*f*t);
end