# w3-multisig

Lightweight multi-signature smart contract wallet for internal corporate treasury disbursements and approval workflows.

## Features
- Configurable threshold of owner approvals required for transaction execution
- Proposal creation, confirmation tracking, and execution handling
- Built-in TypeScript client using `viem` to interact with contracts

## Stack
- Solidity 0.8
- Foundry (forge / anvil)
- TypeScript 5.0
- Viem

## Quickstart

### Prerequisites
- Node.js v18+
- Foundry toolchain

### Smart Contract Setup
1. Install dependencies and compile contracts:
```bash
forge build
```

2. Run contract tests:
```bash
forge test
```

3. Deploy to internal node (Chain ID 1337):
```bash
forge script script/Deploy.s.sol:DeployScript --rpc-url http://127.0.0.1:8545 --private-key $PRIVATE_KEY --broadcast
```

### Client Library Usage
```typescript
import { createWalletClient, http } from 'viem';
import { MultisigClient } from './src';

const client = new MultisigClient({
  contractAddress: '0x1234567890123456789012345678901234567890',
  rpcUrl: 'http://10.0.4.15:8545'
});

// Fetch proposal status for internal approval
const proposal = await client.getProposal(1);
console.log(proposal);
```

## Architecture / Deployment Notes
Deployed on internal corporate EVM network for processing operational expenses, lembur payments, and internal department transfers.