(use-modules (ice-9 textual-ports))
(load "day-one.scm")

(define puzzle-input
  (string->list
   (call-with-input-file
    (string-append (dirname (current-filename)) "/day-one-input.txt")
    get-string-all)))

(display (multiply-three-most-frequent-ids (chars->ids puzzle-input)))
(newline)
(display (multiply-three-least-frequent-ids (chars->ids puzzle-input)))
(newline)
