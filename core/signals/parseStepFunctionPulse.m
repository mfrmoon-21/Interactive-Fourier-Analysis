function matlabCode = parseStepFunctionPulse(userInput, T_width)
    matlabCode = 'x = zeros(size(tau)); ';

    if iscell(userInput)
        userInput = strjoin(userInput, ' ');
    end

    userInput = strtrim(regexprep(userInput, '\s+', ' '));
    if isempty(userInput)
        error('parseStepFunctionPulse:EmptyInput', 'Input string is empty');
    end

    segments = strsplit(userInput, ';');
    segments = cellfun(@strtrim, segments, 'UniformOutput', false);
    segments = segments(~cellfun(@isempty, segments));

    % A leading "0, limit" segment only marks where the pulse starts.
    % Otherwise the pulse starts at tau = 0 and every segment is used.
    firstParts = strsplit(segments{1}, ',');
    if length(firstParts) ~= 2
        error('parseStepFunctionPulse:InvalidFormat', 'Expected "expression, limit"');
    end
    if length(segments) > 1 && strcmp(strtrim(firstParts{1}), '0')
        prevLimitStr = strtrim(firstParts{2});
        firstSegment = 2;
    else
        prevLimitStr = '0';
        firstSegment = 1;
    end

    for i = firstSegment:length(segments)
        segment = segments{i};
        parts = strsplit(segment, ',');
        if length(parts) ~= 2
            error('parseStepFunctionPulse:InvalidFormat', 'Segment %d must be "expression, limit"', i);
        end

        expr         = strtrim(parts{1});
        currLimitStr = strtrim(parts{2});

        maskVar       = sprintf('mask%d', i);
        maskCondition = sprintf('(tau >= %s & tau < %s)', prevLimitStr, currLimitStr);
        matlabCode    = [matlabCode, sprintf('%s = %s; ', maskVar, maskCondition)];

        if contains(expr, 'tau')
            exprSub    = strrep(expr, 'tau', ['tau(' maskVar ')']);
            matlabCode = [matlabCode, sprintf('x(%s) = %s; ', maskVar, exprSub)];
        else
            matlabCode = [matlabCode, sprintf('x(%s) = %s; ', maskVar, expr)];
        end

        prevLimitStr = currLimitStr;
    end

    matlabCode = strtrim(matlabCode);
end