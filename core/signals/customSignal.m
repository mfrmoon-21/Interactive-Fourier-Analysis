function x = customSignal(t, T, A, isPeriodic, userExpression)
    % Generate custom signal based on user-defined expression
    %
    % Inputs:
    %   t              - time vector
    %   T              - period (for periodic) or pulse width parameter (for aperiodic)
    %   A              - amplitude scaling factor
    %   isPeriodic     - boolean flag (true for periodic, false for aperiodic)
    %   userExpression - string containing the signal definition
    %
    % Output:
    %   x - generated custom signal
    %
    % IMPORTANT VARIABLES IN EXPRESSION:
    %   tau - time variable (use this, not 't')
    %         For periodic: tau is within [0, T) (one period)
    %         For aperiodic: tau equals t (full time range)
    %   T   - period or width parameter
    %   x   - output signal (define this using tau and T)
    %
    % VALIDATED EXAMPLES:
    %
    % Example 1: Square Wave (Periodic)
    %   expr = ['x = zeros(size(tau)); ' ...
    %           'x(tau < T/2) = 1; ' ...
    %           'x(tau >= T/2) = -1;'];
    %   t = linspace(0, 3, 1000);
    %   x = customSignal(t, 1, 1, true, expr);
    %
    % Example 2: Triangle Wave (Periodic)
    %   expr = ['x = zeros(size(tau)); ' ...
    %           'mask1 = tau < T/2; ' ...
    %           'x(mask1) = (2/T) * tau(mask1); ' ...
    %           'mask2 = tau >= T/2; ' ...
    %           'x(mask2) = 2 - (2/T) * tau(mask2);'];
    %   t = linspace(0, 3, 1000);
    %   x = customSignal(t, 1, 1, true, expr);
    %
    % Example 3: Gaussian Pulse (Aperiodic)
    %   expr = ['x = zeros(size(tau)); ' ...
    %           'mask = abs(tau) < 2*T; ' ...
    %           'x(mask) = exp(-tau(mask).^2 / (T/2)^2);'];
    %   t = linspace(-5, 5, 1000);
    %   x = customSignal(t, 2, 1, false, expr);
    %
    % Example 4: Rectangular Pulse (Aperiodic)
    %   expr = 'x = double(abs(tau) <= T/2);';
    %   t = linspace(-5, 5, 1000);
    %   x = customSignal(t, 2, 1, false, expr);
    %
    % Example 5: Sinusoidal (Periodic - One-liner)
    %   expr = 'x = sin(2*pi*tau/T);';
    %   t = linspace(0, 3, 1000);
    %   x = customSignal(t, 1, 1, true, expr);
    %
    % COMMON MISTAKES TO AVOID:
    %   ✗ Using 't' instead of 'tau'
    %   ✗ Forgetting to initialize x = zeros(size(tau))
    %   ✗ Not using masks for conditional assignments
    %   ✗ Missing semicolons between statements
    
    % Input validation
    if nargin < 5
        error('customSignal:NotEnoughInputs', ...
              'Function requires 5 inputs: t, T, A, isPeriodic, userExpression');
    end
    
    if isempty(userExpression) || ~ischar(userExpression)
        error('customSignal:InvalidExpression', ...
              'userExpression must be a non-empty string');
    end
    
    if T <= 0
        error('customSignal:InvalidPeriod', ...
              'T (period/width) must be positive');
    end
    
    % Validate that expression uses 'tau' not 't'
    if contains(userExpression, ' t') || contains(userExpression, '(t') || ...
       contains(userExpression, '[t') || contains(userExpression, ',t')
        warning('customSignal:PossibleVariableError', ...
                ['Expression contains variable "t". Did you mean "tau"?\n' ...
                 'Use "tau" for the time variable, not "t".']);
    end
    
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
        
        % Validate output
        if ~isequal(size(x), size(t))
            error('customSignal:SizeMismatch', ...
                  'Expression must produce output x with same size as input t');
        end
        
        if ~isnumeric(x) || ~isreal(x)
            error('customSignal:InvalidOutput', ...
                  'Expression must produce real numeric output');
        end
        
        % Apply amplitude scaling
        x = A * x;
        
    catch ME
        % Provide helpful error message with context
        fprintf('\n=== Custom Signal Error ===\n');
        fprintf('Error Type: %s\n', ME.identifier);
        fprintf('Message: %s\n\n', ME.message);
        fprintf('Your Expression:\n%s\n\n', userExpression);
        fprintf('Tips:\n');
        fprintf('  1. Use "tau" for time variable (not "t")\n');
        fprintf('  2. Start with: x = zeros(size(tau));\n');
        fprintf('  3. Use masks for conditions: mask = (tau < T/2);\n');
        fprintf('  4. Check semicolons between statements\n');
        fprintf('  5. See function help for validated examples\n');
        fprintf('==========================\n\n');
        
        rethrow(ME);
    end
end