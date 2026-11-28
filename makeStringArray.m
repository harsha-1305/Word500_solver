function stringList = makeStringArray(charArray, len)
    if mod(charArray, len)
        error("Huh?")
    end
    stringList = repelem(" ", length(charArray)/len);
    for i = 1:length(stringList)
        stringList(i) = charArray((i-1)*5 + 1:i*5);
    end
end