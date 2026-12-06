(define (multiply-list list)
  (define (multiply list product)
    (if (null? list) product
	(multiply (cdr list) (* (car list) product))))
  (multiply list 1))

(define (take list number)
  (if (zero? number)
      (quote ())
      (cons (car list) (take (cdr list) (- number 1)))))

(define (take-right list number)
  (if (equal? (length list) number)
      list
      (take-right (cdr list) number)))

(define (alist-keys alist)
  (if (null? alist)
      '()
      (cons (car (car alist))
	    (alist-keys (cdr alist)))))

(define (insert list value)
  (cond
   ((null? list) (cons value '()))
   ((> (cdr value) (cdr (car list))) (cons value list))
   (else (cons (car list)
	       (insert (cdr list) value)))))

(define (sort-desc list)
  (if (null? list) '()
      (insert (sort-desc (cdr list)) (car list))))

(define (frequency-table list) 
  (define (make-table list table) 
    (if (null? list)
      table
      (make-table (cdr list) (increment-count (car list) table))))
  (make-table list '()))

(define (increment-count id table)
  (if (assoc id table)
      (replace-at-id table (cons id
	     (+ 1 (cdr (assoc id table)))))
      (cons (cons id 1) table)))

(define (replace-at-id table pair)
  (if (null? table)
      table
      (if (equal? (car pair) (car (car table)))
	  (cons pair (cdr table))
	  (cons (car table) (replace-at-id (cdr table) pair)))))

(define (chars->ids char-list)
  (define (convert char-list id id-list)
    (if (null? char-list)
	id-list
	(if (char=? (car char-list) #\newline)
	    (convert (cdr char-list) 0 (cons id id-list))
	    (convert (cdr char-list) (+ (char->digit (car char-list)) (* 10 id)) id-list))))
  (convert char-list 0 '()))

(define (char->digit char)
  (- (char->integer char) (char->integer #\0)))

(define (multiply-three-most-frequent-ids ids)
  (multiply-list
   (alist-keys
    (take (sort-desc (frequency-table ids)) 3))))

(define (multiply-three-least-frequent-ids ids)
  (multiply-list
   (alist-keys
    (take-right (sort-desc (frequency-table ids)) 3))))
