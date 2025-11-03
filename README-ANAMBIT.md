# Anambit (SIP-010 FT)

A minimal SIP-010–compliant fungible token for the Anamcoin project.

- Name: Anambit
- Symbol: ANMB
- Decimals: 6
- Owner-only mint, user burn, standard transfer and read-only views.

## Files
- `contracts/anambit.clar` — Clarity contract
- `Clarinet.toml` — registers the `anambit` contract

## Usage
Ensure you have Clarinet installed, then:

```bash
clarinet check
```

Open the console to interact locally:

```bash
clarinet console
```

Example calls (use the pre-funded accounts shown in the console):

```clarity
;; Mint 100 ANMB (with 6 decimals) to wallet_1 (only deployer/owner can mint)
(contract-call? .anambit mint u100000000 'ST3J2GVMMM2R07ZFBJDWTYEYAR8FZH5WKDTFJ9AHA)

;; Transfer 25 ANMB from wallet_1 to wallet_2 (call as wallet_1)
(contract-call? .anambit transfer u25000000 'ST3J2GVMMM2R07ZFBJDWTYEYAR8FZH5WKDTFJ9AHA 'ST2CY5V39NHDP9SWDT25TAR0HT8EB8ZKZQ8YKMV7Z none)

;; Read balance
(contract-call? .anambit get-balance 'ST2CY5V39NHDP9SWDT25TAR0HT8EB8ZKZQ8YKMV7Z)

;; Read metadata
(contract-call? .anambit get-name)
(contract-call? .anambit get-symbol)
(contract-call? .anambit get-decimals)
(contract-call? .anambit get-total-supply)
```

Notes:
- `transfer` requires the caller (`tx-sender`) to equal the `sender` argument.
- Supply is reported as `some` value per SIP-010.
- For production, set proper deployment plans in `settings/*.toml`.
