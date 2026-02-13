;; ==============================
;; PULSE CONTRACT - UPGRADED
;; ==============================

;; Error Codes
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-INVALID-AMOUNT (err u101))
(define-constant ERR-PULSE-OVERFLOW (err u102))

;; Owner
(define-constant CONTRACT-OWNER tx-sender)

;; Max pulse limit
(define-constant MAX-PULSE u1000000)

;; Data Variable
(define-data-var pulse uint u0)

;; ==============================
;; Increment by 1
;; ==============================
(define-public (increment)
  (begin
    (asserts! (< (var-get pulse) MAX-PULSE) ERR-PULSE-OVERFLOW)

    (var-set pulse (+ (var-get pulse) u1))

    ;; Emit event
    (print {
      event: "pulse-incremented",
      by: tx-sender,
      new-value: (var-get pulse),
      block: block-height
    })

    (ok (var-get pulse))
  )
)

;; ==============================
;; Increment by custom amount
;; ==============================
(define-public (increment-by (amount uint))
  (begin
    (asserts! (> amount u0) ERR-INVALID-AMOUNT)
    (asserts! (<= (+ (var-get pulse) amount) MAX-PULSE) ERR-PULSE-OVERFLOW)

    (var-set pulse (+ (var-get pulse) amount))

    ;; Emit event
    (print {
      event: "pulse-incremented",
      by: tx-sender,
      increment: amount,
      new-value: (var-get pulse),
      block: block-height
    })

    (ok (var-get pulse))
  )
)

;; ==============================
;; Owner-only Reset
;; ==============================
(define-public (reset)
  (begin
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)

    (var-set pulse u0)

    ;; Emit reset event
    (print {
      event: "pulse-reset",
      by: tx-sender,
      block: block-height
    })

    (ok u0)
  )
)

;; ==============================
;; Read-only: get current value
;; ==============================
(define-read-only (get-current)
  (var-get pulse)
)

;; ==============================
;; Read-only: get status with metadata
;; ==============================
(define-read-only (get-status)
  {
    pulse: (var-get pulse),
    block: block-height,
    owner: CONTRACT-OWNER,
    max-pulse: MAX-PULSE
  }
)
