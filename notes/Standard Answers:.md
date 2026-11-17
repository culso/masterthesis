## Standard Answers:

### Route Cipher

1. Grid dimensions: It should not be adjustable, and your formula is correct: rows = ceil(wordCount / columnCount)
2. Null words: The user has to add fill words manually
3. Code-Word table: This should be an editable table in the options, in which the user can enter plaintext - code-word pairs, that are replaced case-invariantly. Convert ciphertext output to uppercase.
4. Visualization style: Word-level cells, showing the column read-out order and an arrow indicating the read direction in the header
5. Default Values: Load the test vector by default, plus the key and the filled code words table
6. Key input: Free text entry

### Crypto Box

- Grid character set: Accept all characters. Truncate at user input over 100. Pad with 'X' internally at user input under 100.
- Visualization interaction: Buttons around the grid labeled 0-9 for rows and A-J for columns, shifting the corresponding row or column up/down/left/right
- Category in ctoapps.json: Historical

1. The grid should fit on a mobile screen without scrolling
2. Always visible to avoid visual jumps. Alternatively disable them when in "step through key mode"
3. No autoplay, just manual stepping
