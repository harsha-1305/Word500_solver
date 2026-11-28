function score = getScore(word, guess)
    score = zeros(1, 2);
    matches = (word == guess);
    score(1, 1) = sum(matches);

    word(find(matches)) = [];
    guess(find(matches)) = [];
    b = 65:90;

    [a, ~] = histcounts(double(word), 65:91);
    word_counts = [b.' a.'];
    word_counts = word_counts(find(word_counts(:, 2) ~= 0), :);

    [a, ~] = histcounts(double(guess), 65:91);
    guess_counts = [b.' a.'];
    guess_counts = guess_counts(find(guess_counts(:, 2) ~= 0), :);

    score(2) = size(intersect(word_counts, guess_counts, "rows"), 1);
end