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

    if length(segments) < 2
        error('Need at least 2 segments: "start_expr, start_limit; expr, end_limit"');
    end

    % Extract starting limit from first segment
    firstParts = strsplit(segments{1}, ',');
    if length(firstParts) ~= 2
        error('Invalid format. Expected "expression, limit"');
    end
    prevLimitStr = strtrim(firstParts{2});

    % Process from segment 2 onward — each defines [prevLimit, currLimit]
    for i = 2:length(segments)
        segment = segments{i};
        parts = strsplit(segment, ',');
        if length(parts) ~= 2, continue; end

        expr         = strtrim(parts{1});
        currLimitStr = strtrim(parts{2});

        maskVar       = sprintf('mask%d', i-1);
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