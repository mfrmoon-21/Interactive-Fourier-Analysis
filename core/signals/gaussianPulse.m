% Generate Gaussian pulse signal (aperiodic)
% Inputs:
%   t - time vector
%   sigma - standard deviation (controls width)
%   A - amplitude
% Output:
%   x - Gaussian pulse signal

function x = gaussianPulse(t, sigma, A)
    x = A * exp(-(t.^2) / (2*sigma^2));
end