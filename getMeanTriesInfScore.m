function meanTries = getMeanTriesInfScore(wordList)
    tries = zeros(1, length(wordList));

    for i = 1:length(wordList)
        word = convertStringsToChars(wordList(i));

        curList = wordList;
        curTries = 0;

        while length(curList) > 1
            if curTries == 0
                optGuess = 'STARE';
            else
                optGuess = convertStringsToChars(getOptGuess(curList, 0));
            end

            curTries = curTries + 1;
            score = getScore(word, optGuess);
            curList = addFilter(curList, optGuess, score);
        end

        tries(i) = curTries;
        fprintf("%4.0d of %d done | %s = %d \n", i, length(wordList), convertCharsToStrings(word), curTries)
    end
    meanTries = mean(tries);
end