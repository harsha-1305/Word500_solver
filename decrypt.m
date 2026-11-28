function word = decrypt(code)
    code = flip(convertStringsToChars(code));
    if length(code) ~= 5
        error("Huh??")
    end

    word = '     ';
    for i = 0:4
        x = double(code(i+1));
        y = 65 + mod(x-i-40, 26);
        word(i+1) = y;
    end
end