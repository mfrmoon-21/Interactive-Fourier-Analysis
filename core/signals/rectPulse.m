% Generate rectangular pulse signal (aperiodic)
% Inputs:
%   t - time vector
%   width - pulse width
%   A - amplitude
% Output:
%   x - rectangular pulse signal
    
function x = rectPulse(t, width, A)
    x = A * rectangularPulse(-width/2, width/2, t);
end