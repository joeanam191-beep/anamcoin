# AnamBit Clarinet Project

This is a Clarinet project containing a SIP-010 fungible token smart contract named `anambit`.

## Structure
- `Clarinet.toml` — project configuration
- `contracts/anambit.clar` — AnamBit token contract (implements SIP-010)
- `contracts/traits/sip010-ft-trait.clar` — local SIP-010 trait definition
- `tests/` — place tests here (optional)

## Contract summary
- Name: `AnamBit` (symbol `ANMB`), decimals: 6
- Read-only: `get-name`, `get-symbol`, `get-decimals`, `get-total-supply`, `get-balance`, `get-token-uri`
- Public: `transfer(amount, sender, recipient, memo)`, `mint(amount, recipient)` (owner only), `burn(amount, from)`, `set-owner(new-owner)` (owner only)

## Usage
1) Install Clarinet: https://github.com/hirosystems/clarinet
2) From the `clarinet/` directory, run:
   - `clarinet check` to type-check the contracts
   - `clarinet console` to interact locally

### Example (in console)
- Mint: `(contract-call? .anambit mint u1000000 tx-sender)`
- Transfer: `(contract-call? .anambit transfer u1000000 tx-sender 'SP3FBR2AGK1... none)`
- Balance: `(contract-call? .anambit get-balance tx-sender)`

> Note: On deployment, `owner` is initialized to the deployer (`tx-sender`). Only the owner can mint or change ownership.
