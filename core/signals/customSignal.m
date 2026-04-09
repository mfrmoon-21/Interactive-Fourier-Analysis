function x = customSignal(t, T, A, isPeriodic, userExpression)
    
    % Input validation
    if nargin < 5
        error('customSignal_v2:NotEnoughInputs', ...
              'Function requires 5 inputs: t, T, A, isPeriodic, userExpression');
    end
    
    if isempty(userExpression) || ~ischar(userExpression)
        error('customSignal_v2:InvalidExpression', ...
              'userExpression must be a non-empty string');
    end
    
    if T <= 0
        error('customSignal_v2:InvalidPeriod', ...
              'T (period/width) must be positive');
    end
    
    try
        % Initialize time variable
        if isPeriodic
            tau = mod(t, T); % Local time within period
        else
            tau = t; % Full time range
        end
        
        % Detect format: Step function vs MATLAB code
        % Step function has commas and semicolons but no '=' or parentheses
        isStepFormat = contains(userExpression, ',') && ...
                       contains(userExpression, ';') && ...
                       ~contains(userExpression, '=');
        
        if isStepFormat
            % Parse step function format
            if isPeriodic
                % Periodic: use standard parser
                matlabCode = parseStepFunction(userExpression);
            else
                % Aperiodic: use pulse-specific parser (symmetric, zero-padded)
                matlabCode = parseStepFunctionPulse(userExpression, T);
            end
            
            % Execute generated code
            eval(matlabCode);
            
        else
            % Traditional MATLAB code format
            x = zeros(size(t));
            
            % Warn if using 't' instead of 'tau'
            if contains(userExpression, ' t') || contains(userExpression, '(t') || ...
               contains(userExpression, '[t') || contains(userExpression, ',t')
                warning('customSignal_v2:PossibleVariableError', ...
                        ['Expression contains variable "t". Did you mean "tau"?\n' ...
                         'Use "tau" for the time variable, not "t".']);
            end
            
            % Execute user code
            eval(userExpression);
        end
        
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
        fprintf('\nSupported Formats:\n');
        fprintf('  1. Step Function: "expr1, limit1; expr2, limit2; ..."\n');
        fprintf('     Example: "1, T/2; -1, T"\n\n');
        fprintf('  2. MATLAB Code: Use tau, T, and x variables\n');
        fprintf('     Example: "x = zeros(size(tau)); x(tau < T/2) = 1;"\n\n');
        fprintf('Tips:\n');
        fprintf('  - Use "tau" for time variable (not "t")\n');
        fprintf('  - T is the period/width parameter\n');
        fprintf('  - Check semicolons and commas\n');
        fprintf('==========================\n\n');
        
        rethrow(ME);
    end
end