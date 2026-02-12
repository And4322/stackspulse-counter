(define-data-var pulse uint u0)

(define-public (increment)
  (begin
    (var-set pulse (+ (var-get pulse) u1))
    (ok (var-get pulse))
  )
)

(define-read-only (get-current)
  (var-get pulse)
)
