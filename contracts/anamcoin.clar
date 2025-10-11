;; title: anamcoin
;; version: 1.0.0
;; summary: A fungible token implementation for anamcoin
;; description: A comprehensive fungible token smart contract with minting, transferring, and burning capabilities

;; traits
;; (impl-trait 'SP3FBR2AGK5H9QBDH3EEN6DF8EK8JY7RX8QJ5SVTE.sip-010-trait-ft-standard.sip-010-trait)
;; Note: Uncomment the line above when deploying to testnet/mainnet with the proper trait reference

;; token definitions
(define-fungible-token anamcoin)

;; constants
(define-constant CONTRACT_OWNER tx-sender)
(define-constant ERR_OWNER_ONLY (err u100))
(define-constant ERR_INSUFFICIENT_BALANCE (err u101))
(define-constant ERR_INVALID_AMOUNT (err u102))
(define-constant ERR_TOKEN_LAUNCH_FAILED (err u103))
(define-constant ERR_UNAUTHORIZED (err u104))
(define-constant TOKEN_NAME "anamcoin")
(define-constant TOKEN_SYMBOL "ANAM")
(define-constant TOKEN_DECIMALS u6)
(define-constant INITIAL_SUPPLY u1000000000000) ;; 1 million tokens with 6 decimals

;; data vars
(define-data-var token-uri (optional (string-utf8 256)) none)
(define-data-var contract-launched bool false)

;; data maps
(define-map approved-contracts principal bool)

;; public functions

;; SIP-010 Standard Functions
(define-public (transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
  (begin
    (asserts! (or (is-eq tx-sender sender) (is-eq contract-caller sender)) ERR_UNAUTHORIZED)
    (ft-transfer? anamcoin amount sender recipient)
  )
)

(define-public (mint (amount uint) (recipient principal))
  (begin
    (asserts! (is-eq tx-sender CONTRACT_OWNER) ERR_OWNER_ONLY)
    (asserts! (> amount u0) ERR_INVALID_AMOUNT)
    (ft-mint? anamcoin amount recipient)
  )
)

(define-public (burn (amount uint) (sender principal))
  (begin
    (asserts! (or (is-eq tx-sender sender) (is-eq contract-caller sender)) ERR_UNAUTHORIZED)
    (asserts! (> amount u0) ERR_INVALID_AMOUNT)
    (ft-burn? anamcoin amount sender)
  )
)

(define-public (set-token-uri (uri (optional (string-utf8 256))))
  (begin
    (asserts! (is-eq tx-sender CONTRACT_OWNER) ERR_OWNER_ONLY)
    (ok (var-set token-uri uri))
  )
)

(define-public (launch-token)
  (begin
    (asserts! (is-eq tx-sender CONTRACT_OWNER) ERR_OWNER_ONLY)
    (asserts! (not (var-get contract-launched)) ERR_TOKEN_LAUNCH_FAILED)
    (try! (ft-mint? anamcoin INITIAL_SUPPLY CONTRACT_OWNER))
    (var-set contract-launched true)
    (ok true)
  )
)

(define-public (approve-contract (contract principal))
  (begin
    (asserts! (is-eq tx-sender CONTRACT_OWNER) ERR_OWNER_ONLY)
    (ok (map-set approved-contracts contract true))
  )
)

(define-public (revoke-contract (contract principal))
  (begin
    (asserts! (is-eq tx-sender CONTRACT_OWNER) ERR_OWNER_ONLY)
    (ok (map-delete approved-contracts contract))
  )
)

;; read only functions

(define-read-only (get-name)
  (ok TOKEN_NAME)
)

(define-read-only (get-symbol)
  (ok TOKEN_SYMBOL)
)

(define-read-only (get-decimals)
  (ok TOKEN_DECIMALS)
)

(define-read-only (get-balance (who principal))
  (ok (ft-get-balance anamcoin who))
)

(define-read-only (get-total-supply)
  (ok (ft-get-supply anamcoin))
)

(define-read-only (get-token-uri)
  (ok (var-get token-uri))
)

(define-read-only (get-contract-owner)
  (ok CONTRACT_OWNER)
)

(define-read-only (is-contract-launched)
  (ok (var-get contract-launched))
)

(define-read-only (is-contract-approved (contract principal))
  (default-to false (map-get? approved-contracts contract))
)

;; private functions

(define-private (is-owner)
  (is-eq tx-sender CONTRACT_OWNER)
)

;; Initialize contract
;; Uncomment the line below to auto-launch the token upon deployment
;; (launch-token)
