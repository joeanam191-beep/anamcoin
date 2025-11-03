;; Anambit SIP-010 fungible token
;; Minimal compliant FT with owner-only mint and user burn

(define-fungible-token anambit)

(define-data-var contract-owner principal tx-sender)

(define-constant ERR-UNAUTHORIZED u100)

(define-constant TOKEN-NAME "Anambit")
(define-constant TOKEN-SYMBOL "ANMB")
(define-constant TOKEN-DECIMALS u6)

;; SIP-010 read-onlys
(define-read-only (get-name)
  (ok (some TOKEN-NAME))
)

(define-read-only (get-symbol)
  (ok (some TOKEN-SYMBOL))
)

(define-read-only (get-decimals)
  (ok (some TOKEN-DECIMALS))
)

(define-read-only (get-total-supply)
  (ok (some (ft-get-supply anambit)))
)

(define-read-only (get-balance (who principal))
  (ok (ft-get-balance anambit who))
)

;; SIP-010 transfer (memo is accepted but ignored)
(define-public (transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
  (if (is-eq tx-sender sender)
      (ft-transfer? anambit amount sender recipient)
      (err ERR-UNAUTHORIZED))
)

;; Owner-only mint
(define-public (mint (amount uint) (recipient principal))
  (if (is-eq tx-sender (var-get contract-owner))
      (ft-mint? anambit amount recipient)
      (err ERR-UNAUTHORIZED))
)

;; User burn (caller must be the sender)
(define-public (burn (amount uint) (sender principal))
  (if (is-eq tx-sender sender)
      (ft-burn? anambit amount sender)
      (err ERR-UNAUTHORIZED))
)
