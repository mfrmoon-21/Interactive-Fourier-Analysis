function matlabCode = parseStepFunction(userInput)
    % parseStepFunction - Convert user-friendly step function format to MATLAB code
    %
    % Input Format: "func1, limit1; func2, limit2; func3, limit3;"
    %   Each segment: expression, upper_limit
    %   Semicolon separates segments
    %
    % Example Input:
    %   "1.6*tau/(T/3), T/3; -1, 2*T/3; 0.8, T"
    %
    % Output: Valid MATLAB code using tau and T
    %
    % Example Usage:
    %   input = "1.6*tau/(T/3), T/3; -1, 2*T/3; 0.8, T";
    %   code = parseStepFunction(input);
    
    % Initialize output
    matlabCode = 'x = zeros(size(tau)); ';
    
    % Remove whitespace and split by semicolons
    userInput = strtrim(userInput);
    
    % Handle empty input
    if isempty(userInput)
        error('parseStepFunction:EmptyInput', 'Input string is empty');
    end
    
    % Split into segments
    segments = strsplit(userInput, ';');
    
    % Remove empty segments
    segments = segments(~cellfun(@isempty, strtrim(segments)));
    
    if isempty(segments)
        error('parseStepFunction:NoSegments', 'No valid segments found');
    end
    
    % Track previous limit for range creation
    prevLimit = '0';
    
    for i = 1:length(segments)
        segment = strtrim(segments{i});
        
        % Split by comma to get expression and limit
        parts = strsplit(segment, ',');
        
        if length(parts) ~= 2
            error('parseStepFunction:InvalidFormat', ...
                  'Segment %d has invalid format. Expected: "expression, limit"', i);
        end
        
        expr = strtrim(parts{1});
        limit = strtrim(parts{2});
        
        % Validate expression is not empty
        if isempty(expr)
            error('parseStepFunction:EmptyExpression', ...
                  'Expression in segment %d is empty', i);
        end
        
        % Validate limit is not empty
        if isempty(limit)
            error('parseStepFunction:EmptyLimit', ...
                  'Limit in segment %d is empty', i);
        end
        
        % Generate mask and assignment
        if i == 1
            % First segment: from 0 to first limit
            maskCondition = sprintf('(tau < %s)', limit);
        else
            % Subsequent segments: from previous limit to current limit
            maskCondition = sprintf('(tau >= %s & tau < %s)', prevLimit, limit);
        end
        
        % Create mask variable
        maskVar = sprintf('mask%d', i);
        matlabCode = [matlabCode, sprintf('%s = %s; ', maskVar, maskCondition)];
        
        % Evaluate expression
        if contains(expr, 'tau')
            % Expression contains tau - substitute tau with tau(mask)
            % This evaluates the expression only for the masked indices
            exprSubstituted = strrep(expr, 'tau', ['tau(' maskVar ')']);
            matlabCode = [matlabCode, sprintf('x(%s) = %s; ', maskVar, exprSubstituted)];
        else
            % Constant value - direct assignment
            matlabCode = [matlabCode, sprintf('x(%s) = %s; ', maskVar, expr)];
        end
        
        % Update previous limit
        prevLimit = limit;
    end
    
    % Trim trailing space
    matlabCode = strtrim(matlabCode);
end