function filteredList = addFilter(curList, guess, score)
    if ~ischar(guess) || length(guess) ~= 5
        error("Please enter guess as a character array of length 5")
    end

    possibleGuesses = [0 0; 0 1; 0 2; 0 3; 0 4; 0 5; 1 0; 1 1; 1 2; 1 3; 1 4; 2 0; 2 1; 2 2; 2 3; 3 0; 3 1; 3 2; 4 0; 5 0];
    if ~ismember(score, possibleGuesses, "rows")
        error("Invalid guess")
    end
    if all(score == [5 0])
        filteredList = convertCharsToStrings(guess);
        disp("Perfect guess encountered, returning guess!")
        return
    end

    filteredList = [];
    for i = 1:length(curList)
        if isSatisfied(convertStringsToChars(curList(i)), guess, score)
            filteredList = [filteredList curList(i)];
        end
    end
end