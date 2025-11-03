;; AnamBit SIP-010 fungible token implementation

(use-trait sip010-ft-trait .sip010-ft-trait)
(impl-trait sip010-ft-trait)

(define-constant ERR-NOT-AUTHORIZED u100)
(define-constant ERR-INSUFFICIENT-BALANCE u101)

(define-constant TOKEN-NAME "AnamBit")
(define-constant TOKEN-SYMBOL "ANMB")
(define-constant TOKEN-DECIMALS u6)

(define-data-var owner principal tx-sender)
(define-data-var total-supply uint u0)
(define-map balances { account: principal } { amount: uint })

(define-read-only (get-name)
  (ok TOKEN-NAME)
)

(define-read-only (get-symbol)
  (ok TOKEN-SYMBOL)
)

(define-read-only (get-decimals)
  (ok TOKEN-DECIMALS)
)

(define-read-only (get-total-supply)
  (ok (var-get total-supply))
)

(define-read-only (get-balance (who principal))
  (ok (default-to u0 (get amount (map-get? balances { account: who }))))
)

(define-read-only (get-token-uri)
  (ok none)
)

(define-public (set-owner (new-owner principal))
  (begin
    (asserts! (is-eq tx-sender (var-get owner)) ERR-NOT-AUTHORIZED)
    (var-set owner new-owner)
    (ok true)
  )
)

(define-public (mint (amount uint) (recipient principal))
  (begin
    (asserts! (is-eq tx-sender (var-get owner)) ERR-NOT-AUTHORIZED)
    (let ((rec-bal (default-to u0 (get amount (map-get? balances { account: recipient })))) )
      (map-set balances { account: recipient } { amount: (u+ rec-bal amount) })
      (var-set total-supply (u+ (var-get total-supply) amount))
      (ok true)
    )
  )
)

(define-public (burn (amount uint) (from principal))
  (begin
    (asserts!
      (or (is-eq tx-sender from) (is-eq tx-sender (var-get owner)))
      ERR-NOT-AUTHORIZED)
    (let ((bal (default-to u0 (get amount (map-get? balances { account: from })))) )
      (asserts! (>= bal amount) ERR-INSUFFICIENT-BALANCE)
      (map-set balances { account: from } { amount: (u- bal amount) })
      (var-set total-supply (u- (var-get total-supply) amount))
      (ok true)
    )
  )
)

(define-public (transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
  (begin
    (asserts! (is-eq tx-sender sender) ERR-NOT-AUTHORIZED)
    (let (
      (sender-bal (default-to u0 (get amount (map-get? balances { account: sender }))))
      (recipient-bal (default-to u0 (get amount (map-get? balances { account: recipient }))))
    )
      (asserts! (>= sender-bal amount) ERR-INSUFFICIENT-BALANCE)
      (map-set balances { account: sender } { amount: (u- sender-bal amount) })
      (map-set balances { account: recipient } { amount: (u+ recipient-bal amount) })
      (ok true)
    )
  )
)
