function x = customSignal(t, T, A, isPeriodic, userExpression)
    % Generate custom signal based on user-defined expression
    % Inputs:
    %   t - time vector
    %   T - period (for periodic) or pulse width parameter (for aperiodic)
    %   A - amplitude scaling factor
    %   isPeriodic - boolean flag (true for periodic, false for aperiodic)
    %   userExpression - string containing the signal definition
    % Output:
    %   x - generated custom signal
    %
    % Usage Examples:
    %   % Periodic:
    %   expr = 'x = zeros(size(tau)); x(tau < T/2) = 1; x(tau >= T/2) = -1;';
    %   t = linspace(0, 3, 1000);
    %   x = customSignal(t, 1, 1, true, expr);
    %
    %   % Aperiodic:
    %   expr = 'x = exp(-tau.^2 / (T/4)^2);';
    %   t = linspace(-5, 5, 1000);
    %   x = customSignal(t, 2, 1, false, expr);
    
    try
        % Initialize output
        x = zeros(size(t));
        
        if isPeriodic
            % For periodic signals, use modulo to create repeating pattern
            tau = mod(t, T); % Local time within the period
            
        else
            % For aperiodic signals, tau is just t (centered at t=0)
            tau = t;
        end
        
        % Evaluate the user expression
        % The expression should define x using tau and T
        eval(userExpression);
        
        % Apply amplitude scaling
        x = A * x;
        
    catch ME
        error('CustomSignal:EvaluationError', ...
              'Error evaluating custom signal expression:\n%s\n\nExpression:\n%s', ...
              ME.message, userExpression);
    end
end