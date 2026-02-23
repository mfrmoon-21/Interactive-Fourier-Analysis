function matlabCode = parseStepFunctionPulse(userInput, T_width)
    % parseStepFunctionPulse - Creates a pulse centered based on user-defined limits
    % 
    % Logic:
    % - The first limit is the START of the pulse.
    % - Subsequent segments define the function value up to the NEXT limit.
    % - No mirroring/reflection is performed.
    
    % Initialize output
    matlabCode = 'x = zeros(size(tau)); ';
    
    % Handle cell array input
    if iscell(userInput)
        userInput = strjoin(userInput, ' ');
    end
    
    % Clean input string
    userInput = strtrim(regexprep(userInput, '\s+', ' '));
    
    if isempty(userInput)
        error('parseStepFunctionPulse:EmptyInput', 'Input string is empty');
    end
    
    % Split into segments
    segments = strsplit(userInput, ';');
    segments = cellfun(@strtrim, segments, 'UniformOutput', false);
    segments = segments(~cellfun(@isempty, segments));
    
    if length(segments) < 1
        error('Input must have at least one segment: "expr, limit"');
    end

    % --- Step 1: Extract the STARTING limit from the first segment ---
    % We assume the pulse starts at the limit defined in the first segment.
    firstParts = strsplit(segments{1}, ',');
    if length(firstParts) ~= 2
         error('Invalid format. Expected "expression, limit"');
    end
    startLimitStr = strtrim(firstParts{2});
    
    % --- Step 2: Process segments sequentially ---
    % We start from i=1 but use its limit as the boundary for the NEXT segment's math.
    prevLimitStr = startLimitStr;
    
    for i = 1:length(segments)
        segment = segments{i};
        parts = strsplit(segment, ',');
        
        if length(parts) ~= 2, continue; end
        
        expr = strtrim(parts{1});
        currLimitStr = strtrim(parts{2});
        
        % For the very first segment, we just establish the starting point.
        % If there is only one segment, it will define a pulse of 'expr' 
        % from startLimit to currLimit (which would be 0 width).
        % Therefore, we usually expect at least 2 segments or a range.
        
        if i > 1
            maskVar = sprintf('mask%d', i);
            % Create interval: [Previous Limit, Current Limit]
            maskCondition = sprintf('(tau >= %s & tau < %s)', prevLimitStr, currLimitStr);
            
            matlabCode = [matlabCode, sprintf('%s = %s; ', maskVar, maskCondition)];
            
            % Assign expression
            if contains(expr, 'tau')
                % Vectorized substitution for MATLAB eval
                exprSub = strrep(expr, 'tau', ['tau(' maskVar ')']);
                matlabCode = [matlabCode, sprintf('x(%s) = %s; ', maskVar, exprSub)];
            else
                matlabCode = [matlabCode, sprintf('x(%s) = %s; ', maskVar, expr)];
            end
        end
        
        % Update boundary for the next iteration
        prevLimitStr = currLimitStr;
    end
    
    matlabCode = strtrim(matlabCode);
end