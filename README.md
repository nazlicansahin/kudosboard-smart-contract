# KudosBoard Smart Contract
## Group: Leo Ahmet Kok - Nazlican Sahin
---
## Optional frontend demo located at: index.html  --use liveserver for healthy process
##  ⭐ 1. Contract Information

- **Network:** Sepolia Testnet  
- **Contract Name:** `KudosBoard`  
- **Solidity Version:** `^0.8.20`  
- **Deployed Address:**  
  **`0xA0446EF679FD9C1DBC0840dB638b3Da05d5e8CeF`**

- **Etherscan Link:**  
  https://sepolia.etherscan.io/address/0xA0446EF679FD9C1DBC0840dB638b3Da05d5e8CeF

- **ABI Location:** `abi/KudosBoard.json`

---

##  ⭐ 2. Contract Description

The contract stores a list of kudos entries.  
Each kudos has:

- `from`: sender address  
- `message`: text message  
- `amount`: numeric score  
- `timestamp`: block timestamp  

The contract allows anyone to:
- Send kudos to another address  
- Read all kudos received by an address  
- Count how many kudos an address has  

Smart contract code is located in:contracts/KudosBoard.sol
---

##  ⭐ 3. How to Interact (Hardhat Console)

First run:

```bash
npx hardhat console --network sepolia
Then in the interactive console:

1. Connect to the contract
const address = "0xA0446EF679FD9C1DBC0840dB638b3Da05d5e8CeF";
const [signer] = await ethers.getSigners();
const me = await signer.getAddress();
const contract = await ethers.getContractAt("KudosBoard", address, signer);
2. Send kudos (example)
const recipient = "0x000000000000000000000000000000000000dEaD";

await contract.sendKudos(
  recipient,
  5,
  "My first on-chain kudos"
);
3. Read data
await contract.getKudosCount(recipient);
await contract.getKudosFor(recipient);
You will receive an array of struct data directly from the blockchain.

##  ⭐ 4. Deployment Instructions (Reproducible)
npx hardhat compile
npx hardhat run scripts/deploy.ts --network sepolia
Deployment script is located at: scripts/deploy.ts

##  ⭐ 5. Project Structure
contracts/
  KudosBoard.sol

scripts/
  deploy.ts

abi/
  KudosBoard.json

hardhat.config.ts
package.json
README.md
.env   (not committed)
##  ⭐ 6. ABI File

The ABI used to interact with the contract is stored in: abi/KudosBoard.json
It is required for frontends, Hardhat scripts, or Ethers.js connections.


