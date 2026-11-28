# Word500_solver

Was having a pretty tough time with this wordle-spinoff called Word500 (https://word500.com/), so I built a solver for it xD

Definitely the best possible use of my time 👍

---

## How it works -

Note that below is just an outline of what I had to do. If you want to use the solver for yourself, just download and run the files. Instructions come after this section.

### Obtaining words list -

On the website, do Ctrl+Shift+I to open the debugger. Go to Network, and you'll find the API https://word500.com/word-list.js?v=5, which contains the list of encrypted words.
If you go to the debugger and open https://word500.com/game-engine.js?v=5, then in line 1047 (after pretty printing) the `function encryptWord(input)` shows the encryption scheme used -

```
function encryptWord(input) { //Encrypt
  let n = '';
  let j;
  for (let i = 0; i < 5; i++) {
    j = input.charCodeAt(i);
    if (j > 100) {
      n = String.fromCharCode(408 - j) + n;
    } else {
      n = String.fromCharCode(65 + ((j + i - 64) % 26)) + n;
    }
  }
  return n;
}
```

The encryption is a simple Caeser shift, and under restricted range (since A-Z occupies Unicode 65-90), can be inverted as `j = 65 + ((n − i − 40) % 26)`. The `if (j > 100)` block handles a-z, so we can ignore that by ensuring the code only runs on capital letters (doesn't make a difference).

The API also breaks down the word list into different variables, `en0, en1, en2, en3, en4`. The usage of these can be found in line 490, in `const generateWordList`. Essentially, `en1 + en2 + en3` is the list of all words that can be answers at the highest difficulty, and appending `en4` to that gives the list of all words that are accepted as guesses. The code thus does not consider `en4` as part of the word list, and runs calculations upto `en3` alone.

### The solver -

The below approach is not novel, and similar approaches have been used by notable YouTubers (like 3b1b, for example) to tackle wordle. Essentially, the game assigns a score to each guess, which is the Shannon entropy of the space of possible answers after the guess is made. To put it more concretely, each guess can have one of the following results -

`(correct_letters_correct_place , correct_letters_wrong_place) = (0, 0) or (0, 1) or (0, 2) or (0, 3) or (0, 4) or (0, 5) or (1, 0) or (1, 1) or (1, 2) or (1, 3) or (1, 4) or (2, 0) or (2, 1) or (2, 2) or (2, 3) or (3, 0) or (3, 1) or (3, 2) or (4, 0) or (5, 0)`.

Note that the third (red) score given on the word500 site is redundant, and that `(4, 1)` is not a possible score due to contradiction of the incorrect letter being forced to be in the right place.

Next, for each guess, the code checks the possible scores for every possible answer. The number of occurances of a score `i` is recorded and normalized to give the probability `p_i`, from which the Shannon information for that score can be calculated as `-p_i*log(p_i)`. The information score for that guess is then the sum of Shannon information for all possible scores that guess could create. Theory behind the validity of the Shannon information can be found elsewhere.

The algorithm then suggests the word with the most Shannon information to be played. The user may enter their word of choice, and then feed the resulting score to the algorithm. The algorithm then removes all the words which cannot give rise to that score, and then suggests the guess with the most Shannon information for the words remaining. The process continues till the list of possible words has only one word remaining.

---

## Usage -

The variable `wordList` saved in `wordlist.mat` contains the decrypted word list. The user may choose to regenerate this by making modifications to the encrypted word list in `main.m` and running it. Note that the turn 1 guess for the included word list has been precalculated as 'STARE', since running the computation for the entire word list takes too long.

Running `getOptGuess(wordList, 1)` generates the optimal guess for the wordList, with the second variable controlling is progress messages should be printed or not.

Once the user enters their guess to the website and receives the score for it, run `wordList = addFilter(wordList, guess, score)` to remove all unsatisfying words from the list. `guess` should be a character array of length 5, and `score` should be a 1x2 double array.

Then, running `getOptGuess(wordList, 1)` again gives the new optimal guess for the truncated word list. The user can monitor the number of elements in `wordList` via the workspace and see when there is only one word remaining.

---

### NOTES -

The current algorithm posits a mean of 3.97 guesses per word (calculated by brute force using `getMeanTriesInfScore(wordList)`. Since this is just a fun project, I have not looked into if this is optimal or not, but it's interesting enough to explore with.

---

glhf lol this game genuinely pmo sm to the point of sinking hours into building a solver for it xD
