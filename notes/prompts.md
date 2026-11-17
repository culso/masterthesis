### Prompt for Box Cipher

Build a CTO app for the Crypto Box cipher (slug cryptobox).

### Goal

Learners should understand how shifting the rows and columns of a square grid encrypts a text, and why the shifts can be undone.

### Source

https://www.ciphermachinesandcryptology.com/en/cryptobox.htm

### How it works

- The box is a square grid of size 10x10
- The plaintext is written into the square grid, character by character, row by row.
- The key describes a sequence of moves, separated by spaces.
- Each move consists of a row or column identifier (0–9 for rows, A–J for columns) and a direction (L/R for rows, U/D for columns).
- Encryption is done by applying the moves in order to the grid, then reading the characters out row by row.
- Decryption is done by applying the moves in reverse order, with the opposite direction, then reading the characters out row by row.

### Test vector

Plaintext = "THEQUICKBROWNFOXJUMPSOVERTHELAZYDOGPACKMYBOXWITHFIVEDOZENLIQUORJUGSSPHINXOFBLACKQUARTZJUDGEMYVOWXXXX"
Key = "3R GU 0L 0L AD BU 0L 4R HU 4L"
Ciphertext = "WUIJKBRUHEEONFOXHEMPOZVERTPALASBYDOGTNCKMEOXWILHFIYODOZESSIQVNRJUGLAPHUUXOFBJUCKIMARTZXXDGQQYVOWCTXX"

### Must have

- encryption and decryption
- random key generation of variable length (default 10 moves)
- an interactive visualization of the grid where the user can shift rows and columns with buttons and step through the key

### Done when

- algorithm tests pass (including the test vector)
- readmes in English and German
- registry entry and icon exist
- app works at 375 px and in dark mode

Before planning, ask me about anything that is unclear.

# Prompt for Route Cipher

Build a CTO app for the Route Cipher (slug routecipher).

### Goal:

Learners should understand how the Union Army in the American Civil War hid messages by writing words into a grid and reading them out along a route, and why code words and null words made it hard to break. Source: "Impractical Python Projects" by Lee Vaughan, 2018, 424 pp., chapter 4, Project #8.

### Notes on how it works:

- Words written row by row into the cells of a grid, then read out along a route specified by a key
- Key lists the columns in reading order, a negative number means bottom to top
- Key length = number of columns;
- Grid and encryption/decryption is word-based, not character-based
- Grid size is calculated automatically given the plaintext length (word count) and key length
- Null words are added manually to the ciphertext
- Code words can be added via a table in the options
- Code words are case-insensitive
- Encryption return uppercase words
- Decryption uses the key to write the words into the grid in the order specified by the key, then reads them out row by row

### Test vector (REST IS JUST FILLER are null words added by hand to the plaintext):

Plaintext = "Enemy cavalry heading to Tennessee with rebels gone you are free to transport your supplies south REST IS JUST FILLER"
Code Words (Plaintext -> Codeword): (Enemy -> VILLAGE, Cavalry -> ROANOKE, Tennessee -> GODWIN, Rebels -> SNOW)
Key = "-1 2 -3 4"
Ciphertext = "REST TRANSPORT YOU GODWIN VILLAGE ROANOKE WITH ARE YOUR IS JUST SUPPLIES FREE SNOW HEADING TO GONE TO SOUTH FILLER"

### Must have:

- encryption and decryption of text with only A–Z, a–z and blanks
- only full grids are processed, otherwise a warning shows how many words are
  missing (nothing is filled in automatically)
- random key generation that keeps the number of columns
- an editable code-word table (case-insensitive)
- a visualization of the grid that shows the route

### Done when:

- algorithm tests pass (including the test vector)
- readmes in English and German
- registry entry and icon exist
- the app works at 375 px and in dark mode (tested in a browser)

Before planning, ask me about anything that is unclear.
