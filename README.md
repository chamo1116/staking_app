# Staking App

A decentralized staking application built on Ethereum that allows users to stake ERC-20 tokens and earn ETH rewards. This project demonstrates core DeFi concepts including token staking, reward distribution, and time-locked withdrawals.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Architecture](#architecture)
- [Smart Contracts](#smart-contracts)
- [Installation](#installation)
- [Usage](#usage)
- [Testing](#testing)
- [Security Considerations](#security-considerations)
- [License](#license)

## 🎯 Overview

The Staking App is a DeFi protocol that enables users to:

- Stake a fixed amount of ERC-20 tokens
- Earn ETH rewards after a specified staking period
- Withdraw their staked tokens at any time
- Claim rewards once the staking period has elapsed

This implementation uses OpenZeppelin's battle-tested contracts for security and follows Solidity best practices including the CEI (Checks-Effects-Interactions) pattern.

## ✨ Features

### Core Functionality

- **Fixed Amount Staking**: Users must stake exactly the predefined amount
- **Time-Locked Rewards**: Rewards can only be claimed after the staking period
- **ETH Rewards**: Rewards are distributed in ETH
- **Owner Controls**: Contract owner can modify staking parameters
- **Event Logging**: Comprehensive event emission for transparency

### Security Features

- **Reentrancy Protection**: Uses CEI pattern for safe external calls
- **Access Control**: Owner-only functions for critical operations
- **Input Validation**: Comprehensive require statements
- **Safe Token Transfers**: Uses OpenZeppelin's ERC20 implementation

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐
│   StakingToken  │    │   StakingApp    │
│   (ERC20)       │◄───┤   (Main Logic)  │
│                 │    │                 │
│ - mint()        │    │ - deposit()     │
│ - transfer()    │    │ - withdraw()    │
│ - approve()     │    │ - claimRewards()│
└─────────────────┘    └─────────────────┘
                              │
                              ▼
                       ┌─────────────────┐
                       │   ETH Rewards   │
                       │   Distribution  │
                       └─────────────────┘
```

## 📄 Smart Contracts

### StakingToken.sol

A simple ERC-20 token contract used for staking.

**Key Functions:**

- `mint(uint256 amount)`: Mint new tokens (public function for testing)
- Inherits all standard ERC-20 functions from OpenZeppelin

### StakingApp.sol

The main staking contract that handles all staking logic.

**State Variables:**

- `stakingToken`: Address of the ERC-20 token used for staking
- `stakingPeriod`: Time period (in seconds) before rewards can be claimed
- `fixedStakingAmount`: Exact amount of tokens required for staking
- `rewardPerPeriod`: ETH reward amount per staking period
- `userBalance`: Mapping of user addresses to their staked amounts
- `elapsePeriod`: Mapping of user addresses to their last claim timestamp

**Key Functions:**

#### For Users

- `depositTokens(uint256 tokenAmount)`: Stake tokens (must be exact fixed amount)
- `withdrawTokens()`: Withdraw all staked tokens
- `claimRewards()`: Claim ETH rewards (only after staking period)

#### For Owner

- `changeStakingPeriod(uint256 newPeriod)`: Update the staking period
- `receive()`: Receive ETH for reward distribution

## 🚀 Installation

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- Git

### Setup

1. Clone the repository:

```bash
git clone <repository-url>
cd staking_app
```

2. Install dependencies:

```bash
forge install
```

3. Build the contracts:

```bash
forge build
```

## 💻 Usage

### Basic Workflow

1. **Deploy Contracts**:

```solidity
// Deploy StakingToken
StakingToken token = new StakingToken("Staking Token", "STK");

// Deploy StakingApp
StakingApp staking = new StakingApp(
    address(token),    // staking token address
    owner,            // contract owner
    86400,           // staking period (1 day)
    1000 * 10**18,   // fixed staking amount (1000 tokens)
    0.1 ether        // reward per period (0.1 ETH)
);
```

2. **Fund the Contract** (Owner only):

```solidity
// Send ETH to contract for rewards
(bool success,) = address(staking).call{value: 10 ether}("");
```

3. **User Staking**:

```solidity
// Approve tokens
token.approve(address(staking), 1000 * 10**18);

// Stake tokens
staking.depositTokens(1000 * 10**18);
```

4. **Claim Rewards** (after staking period):

```solidity
staking.claimRewards();
```

5. **Withdraw Tokens**:

```solidity
staking.withdrawTokens();
```

### Contract Parameters

| Parameter            | Description                          | Example         |
| -------------------- | ------------------------------------ | --------------- |
| `stakingToken`       | ERC-20 token address                 | `0x1234...`     |
| `stakingPeriod`      | Time before rewards unlock (seconds) | `86400` (1 day) |
| `fixedStakingAmount` | Required staking amount              | `1000 * 10**18` |
| `rewardPerPeriod`    | ETH reward per period                | `0.1 ether`     |

## 🧪 Testing

The project includes comprehensive tests covering all functionality:

### Run Tests

```bash
# Run all tests
forge test

# Run with verbose output
forge test -vvv

# Run specific test
forge test --match-test testDepositTokensCorrectly

# Run with gas reporting
forge test --gas-report
```

### Test Coverage

- ✅ Contract deployment
- ✅ Token staking functionality
- ✅ Reward claiming mechanism
- ✅ Token withdrawal
- ✅ Access control (owner functions)
- ✅ Error conditions and edge cases
- ✅ Event emission verification

### Key Test Scenarios

- Deposit exact required amount
- Prevent multiple deposits per user
- Time-locked reward claiming
- Proper token transfers
- Owner-only function restrictions
- ETH reward distribution

## 🔒 Security Considerations

### Implemented Security Measures

- **CEI Pattern**: All external calls happen after state updates
- **Access Control**: Owner-only functions for critical operations
- **Input Validation**: Comprehensive require statements
- **Safe Transfers**: Uses OpenZeppelin's battle-tested ERC20
- **Reentrancy Protection**: State updates before external calls

### Potential Risks

- **Centralization**: Owner can change staking parameters
- **Single Point of Failure**: Owner controls reward funding
- **Fixed Amount Limitation**: Users can only stake exact amount
- **No Emergency Pause**: No circuit breaker mechanism

### Recommendations for Production

1. Implement multi-signature wallet for owner functions
2. Add emergency pause functionality
3. Implement gradual parameter changes with timelock
4. Add maximum staking limits
5. Consider implementing slashing mechanisms
6. Add comprehensive audit before mainnet deployment

## 📊 Gas Optimization

The contract is optimized for gas efficiency:

- Minimal state variables
- Efficient storage patterns
- Single external call per function
- Optimized event emission

## 🔧 Development

### Code Style

- Follows Solidity style guide
- Uses OpenZeppelin standards
- Comprehensive NatSpec documentation
- Consistent naming conventions

### Dependencies

- OpenZeppelin Contracts: `^4.9.0`
- Foundry: Latest version
- Solidity: `^0.8.24`

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📞 Support

For questions and support:

- Create an issue in the repository
- Check the test files for usage examples
- Review the OpenZeppelin documentation

## 🔗 Related Resources

- [Foundry Documentation](https://book.getfoundry.sh/)
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/)
- [Solidity Documentation](https://docs.soliditylang.org/)
- [Ethereum Development](https://ethereum.org/developers/)

---

**⚠️ Disclaimer**: This is an educational project. Do not use in production without proper auditing and security review.
