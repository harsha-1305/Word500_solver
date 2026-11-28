function infScore = getInfScore(curList, guess)
    possibleGuesses = [0 0; 0 1; 0 2; 0 3; 0 4; 0 5; 1 0; 1 1; 1 2; 1 3; 1 4; 2 0; 2 1; 2 2; 2 3; 3 0; 3 1; 3 2; 4 0; 5 0];
    guessAnsProbs = zeros(1, size(possibleGuesses, 1));

    for i = 1:length(curList)
        word = convertStringsToChars(curList(i));
        score = getScore(word, guess);
        [~, scoreIndex] = ismember(score, possibleGuesses, "rows");
        guessAnsProbs(scoreIndex) = guessAnsProbs(scoreIndex) + 1;
    end
    guessAnsProbs = guessAnsProbs./sum(guessAnsProbs);
    guessAnsProbs = guessAnsProbs(find(guessAnsProbs));

    infScore = sum(-guessAnsProbs.*log(guessAnsProbs));
end