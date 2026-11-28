function optGuess = getOptGuess(curList, msgs)
    % stdScores = zeros(1, length(curList));
    % for i = 1:length(curList)
    %     guess = convertStringsToChars(curList(i));
    %     stdScores(i) = getStdScore(curList, guess);
    %     fprintf("%4.0d of %d completed | %s = %3.2f \n", i, length(curList), guess, stdScores(i))
    % end    
    % [~, optIndex] = min(stdScores);

    infScores = zeros(1, length(curList));
    for i = 1:length(curList)
        guess = convertStringsToChars(curList(i));
        infScores(i) = getInfScore(curList, guess);
        if msgs
            fprintf("%4.0d of %d completed | %s = %3.2f \n", i, length(curList), guess, infScores(i))
        end
    end    
    [~, optIndex] = max(infScores);

    optGuess = curList(optIndex);
end