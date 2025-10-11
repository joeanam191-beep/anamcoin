# Anamcoin (ANAM) - Fungible Token Smart Contract

A comprehensive fungible token implementation for the Stacks blockchain using Clarity smart contracts.

## 📋 Overview

Anamcoin is a SIP-010 compliant fungible token built on the Stacks blockchain. It features standard token functionality including minting, burning, transferring, and administrative controls.

### Token Details
- **Name**: anamcoin
- **Symbol**: ANAM  
- **Decimals**: 6
- **Initial Supply**: 1,000,000 tokens
- **Standard**: SIP-010 Fungible Token Standard

## 🏗️ Project Structure

```
anamcoin/
├── contracts/
│   └── anamcoin.clar          # Main token contract
├── tests/
│   └── anamcoin.test.ts       # Contract tests
├── settings/
│   ├── Devnet.toml           # Development network settings
│   ├── Testnet.toml          # Testnet settings
│   └── Mainnet.toml          # Mainnet settings
├── Clarinet.toml             # Project configuration
├── package.json              # Node.js dependencies
├── tsconfig.json             # TypeScript configuration
├── vitest.config.js          # Test configuration
└── README.md                 # This file
```

## 🚀 Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Clarity development environment
- [Node.js](https://nodejs.org/) (v16 or higher)
- [npm](https://www.npmjs.com/) or [yarn](https://yarnpkg.com/)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd anamcoin
```

2. Install dependencies:
```bash
npm install
```

3. Check contract syntax:
```bash
clarinet check
```

## 🔧 Usage

### Local Development

#### Check Contract Syntax
```bash
clarinet check
```

#### Run Tests
```bash
clarinet test
```

#### Start Local Development Server
```bash
clarinet integrate
```

### Contract Functions

#### Public Functions

##### SIP-010 Standard Functions

**transfer**
```clarity
(transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
```
Transfers tokens from sender to recipient.

**mint** (Owner only)
```clarity
(mint (amount uint) (recipient principal))
```
Mints new tokens to the specified recipient.

**burn**
```clarity
(burn (amount uint) (sender principal))
```
Burns tokens from the sender's balance.

##### Administrative Functions

**launch-token** (Owner only)
```clarity
(launch-token)
```
Initializes the token by minting the initial supply to the contract owner.

**set-token-uri** (Owner only)
```clarity
(set-token-uri (uri (optional (string-utf8 256))))
```
Sets the token URI for metadata.

**approve-contract** (Owner only)
```clarity
(approve-contract (contract principal))
```
Approves a contract for special privileges.

**revoke-contract** (Owner only)
```clarity
(revoke-contract (contract principal))
```
Revokes contract approval.

#### Read-Only Functions

**get-name**
```clarity
(get-name)
```
Returns the token name.

**get-symbol**
```clarity
(get-symbol)
```
Returns the token symbol.

**get-decimals**
```clarity
(get-decimals)
```
Returns the number of decimals.

**get-balance**
```clarity
(get-balance (who principal))
```
Returns the balance of a specific address.

**get-total-supply**
```clarity
(get-total-supply)
```
Returns the total token supply.

**get-token-uri**
```clarity
(get-token-uri)
```
Returns the token URI.

**get-contract-owner**
```clarity
(get-contract-owner)
```
Returns the contract owner address.

**is-contract-launched**
```clarity
(is-contract-launched)
```
Returns whether the token has been launched.

**is-contract-approved**
```clarity
(is-contract-approved (contract principal))
```
Checks if a contract is approved.

## 🧪 Testing

Run the test suite:
```bash
clarinet test
```

Run tests with coverage:
```bash
npm run test:coverage
```

## 🔒 Security Features

- **Owner-only functions**: Critical functions like minting are restricted to the contract owner
- **Authorization checks**: Transfer and burn functions verify sender authorization
- **Input validation**: Amount validation prevents invalid operations
- **Launch protection**: Prevents multiple initializations of the token supply

## 📊 Error Codes

| Code | Constant | Description |
|------|----------|-------------|
| u100 | ERR_OWNER_ONLY | Function restricted to contract owner |
| u101 | ERR_INSUFFICIENT_BALANCE | Insufficient token balance |
| u102 | ERR_INVALID_AMOUNT | Invalid amount (must be > 0) |
| u103 | ERR_TOKEN_LAUNCH_FAILED | Token already launched |
| u104 | ERR_UNAUTHORIZED | Unauthorized sender |

## 🌐 Deployment

### Testnet Deployment

1. Configure your testnet settings in `settings/Testnet.toml`
2. Deploy using Clarinet:
```bash
clarinet deployments generate --testnet
clarinet deployments apply --testnet
```

### Mainnet Deployment

1. Configure your mainnet settings in `settings/Mainnet.toml`
2. Deploy using Clarinet:
```bash
clarinet deployments generate --mainnet
clarinet deployments apply --mainnet
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

If you encounter any issues or have questions:

1. Check the [Clarinet Documentation](https://docs.hiro.so/clarinet)
2. Review the [Stacks Documentation](https://docs.stacks.co/)
3. Open an issue in this repository

## 🔗 Useful Links

- [Stacks Blockchain](https://www.stacks.co/)
- [Clarity Language Reference](https://docs.stacks.co/clarity)
- [SIP-010 Fungible Token Standard](https://github.com/stacksgov/sips/blob/main/sips/sip-010/sip-010-fungible-token-standard.md)
- [Clarinet Documentation](https://docs.hiro.so/clarinet)

---

**Note**: This contract is for educational and development purposes. Please conduct thorough testing and security audits before deploying to mainnet.
