# ☕ CupaCoffee Smart Contract

CupaCoffee is a simple Ethereum smart contract that allows users to buy virtual cups of coffee by sending Ether. Each coffee costs **0.001 ETH**, and the contract owner can later withdraw the collected funds.
The project is designed to be built and tested using **Hardhat**.

---

## 📌 Features

* Buy one or more cups of coffee using ETH
* Fixed coffee price (0.001 ETH per cup)
* Tracks number of coffees bought per address
* Owner-only withdrawal of contract balance
* Emits events for purchases and withdrawals
* Written in Solidity `^0.8.31`
* MIT licensed

---

## 🛠 Tech Stack

* **Solidity**
* **Hardhat**
* **Ethereum (EVM compatible networks)**

---

## 📄 Smart Contract Overview

### Key Variables

* `owner`, contract deployer, allowed to withdraw funds
* `coffeePrice`, price per coffee, 0.001 ETH
* `coffeesBrought`, mapping of address to coffee quantity

### Events

* `CoffeePurchased`, emitted when a user buys coffee
* `FundsWithdrawn`, emitted when owner withdraws ETH

---

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/cupacoffee.git
cd cupacoffee
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Compile the Contract

```bash
npx hardhat compile
```

### 4. Run Tests (optional)

```bash
npx hardhat test
```

### 5. Deploy

```bash
npx hardhat run scripts/deploy.js --network localhost
```

---

## 🧾 Example Usage

* Buy coffee

```solidity
buyCoffee(2) // send 0.002 ETH
```

* Withdraw funds, owner only

```solidity
withdraw()
```

* Check contract balance

```solidity
getContractBalance()
```

---

## 🔐 Security Notes

* Uses `call` instead of `transfer` for safer ETH withdrawal
* Owner-only access enforced via modifier
* Solidity version with built-in overflow checks

---

## 📜 License

This project is licensed under the **MIT License**.

