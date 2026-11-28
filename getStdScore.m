function stdScore = getStdScore(curList, guess)
    possibleGuesses = [0 0; 0 1; 0 2; 0 3; 0 4; 0 5; 1 0; 1 1; 1 2; 1 3; 1 4; 2 0; 2 1; 2 2; 2 3; 3 0; 3 1; 3 2; 4 0];
    guessAnsSizes = zeros(1, size(possibleGuesses, 1));

    for i = 1:size(possibleGuesses, 1)
        score = possibleGuesses(i, :);
        curGuessList = addFilter(curList, guess, score);
        guessAnsSizes(i) = length(curGuessList);
    end
    stdScore = std(guessAnsSizes);
end