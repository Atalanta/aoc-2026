(use-modules (spec suite))
(load "../day-one.scm")

(describe "Day 1"
  (describe "multiply-list"
    (it "returns the product of the values in a list of numbers"
      (expect equal? (multiply-list '(2 4 6)) 48)))

  (describe "take-right"
    (it "returns N items from the back of a list when the list is >= N in length"
      (expect equal? (take-right '(1 2 3 4 5) 3) '(3 4 5)))
    (it "returns an empty list when the count is zero"
      (expect null? (take-right '(a b) 0))))

  (describe "take"
    (it "returns N items from the front of a list when the list is >= N in length"
      (expect equal? (take '(1 2 3 4 5) 3) '(1 2 3)))
    (it "returns an empty list when the count is zero"
      (expect null? (take '(a b) 0))))
  
  
  (describe "alist-keys"
    (it "returns a list of the keys of an alist"
      (expect equal? (alist-keys '((1 . 2) (2 . 4) (3 . 6)))
              '(1 2 3))))

  (describe "insert"
    (it "inserts a key/value pair into a descendingly sorted list, sorted by value, at the right location"
      (define handicap-distribution '((11 . 26) (21 . 12) (3 . 8) (28 . 6)))
      (define low-handicapper '(8 . 20))
      (define updated-distribution '((11 . 26) (8 . 20) (21 . 12) (3 . 8) (28 . 6)))
      (expect equal? (insert handicap-distribution low-handicapper)
              updated-distribution)))

  (describe "sort-desc"
    (it "sorts the list in descending order by value"
      (define handicap-distribution '((3 . 8) (11 . 26) (21 . 12) (28 . 6)))
      (define sorted-distribution '((11 . 26) (21 . 12) (3 . 8) (28 . 6)))
      (expect equal? (sort-desc handicap-distribution)
              sorted-distribution)))

  (describe "frequency-table"
    (it "builds an alist showing the frequency with which individual IDs occur in a list"
      (define table (frequency-table '(1 2 2 3 3 3)))
      (expect equal? (assoc 1 table) '(1 . 1))
      (expect equal? (assoc 2 table) '(2 . 2))
      (expect equal? (assoc 3 table) '(3 . 3))))

  (describe "increment-count"
    (context "when the ID has no entry"
      (it "creates an entry with a count of 1"
        (expect equal? (increment-count 3828 '((1 . 1)))
                '((3828 . 1) (1 . 1)))))
    (context "when the table already has an entry"
      (it "increments the count for the existing entry by one"
        (expect equal? (increment-count 1 '((1 . 1)))
                '((1 . 2))))))

  (describe "replace-at-id"
    (it "returns a new alist with an updated entry at key `id`"
      (define ages '((melisande . 18) (will . 22) (atalanta . 21)))
      (define birthday-child '(will . 23))
      (expect equal? (replace-at-id ages birthday-child)
              '((melisande . 18) (will . 23) (atalanta . 21)))))

  (describe "multiply-three-most-frequent-ids"
    (it "multiplies the three most frequent IDs in the puzzle example"
      (define puzzle-example-ids '(57 57 55 57 76 78 57 45 43 78 43
                                      76 43 78 57 45 57 76 43 43 76))
      (define puzzle-example-answer 186276)
      (expect equal? (multiply-three-most-frequent-ids puzzle-example-ids)
              puzzle-example-answer)))

  (describe "multiply-three-least-frequent-ids"
    (it "multiplies the three lesst frequent IDs in the puzzle example"
      (define puzzle-example-ids '(57 57 55 57 76 78 57 45 43 78 43
                                      76 43 78 57 45 57 76 43 43 76))
      (define puzzle-example-answer 193050)
      (expect equal? (multiply-three-least-frequent-ids puzzle-example-ids)
              puzzle-example-answer)))

  (describe "chars->ids"
    (it "converts a list of character literals, including newlines, to a list of numeric ids"
      (define char-list '(#\8 #\4 #\1 #\newline #\1 #\9 #\1 #\newline #\9 #\3 #\2 #\newline))
      (define converted-ids (chars->ids char-list))
      (expect member 841 converted-ids)
      (expect member 191 converted-ids)
      (expect member 932 converted-ids)
      (expect equal? (length converted-ids) 3)))

  (describe "char->digit"
    (it "converts a character literal representing 0-9 into the literal digit 0-9"
      (expect equal? (char->digit #\4) 4))))
