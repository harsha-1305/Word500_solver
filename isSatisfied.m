function check = isSatisfied(word, guess, score)
    matches = (word == guess);
    if sum(matches) ~= score(1)
        check = 0;
        return
    end

    word(find(matches)) = [];
    guess(find(matches)) = [];
    b = 65:90;

    [a, ~] = histcounts(double(word), 65:91);
    word_counts = [b.' a.'];
    word_counts = word_counts(find(word_counts(:, 2) ~= 0), :);

    [a, ~] = histcounts(double(guess), 65:91);
    guess_counts = [b.' a.'];
    guess_counts = guess_counts(find(guess_counts(:, 2) ~= 0), :);

    if size(intersect(word_counts, guess_counts, "rows"), 1) ~= score(2)
        check = 0;
        return
    end

    check = 1;
end