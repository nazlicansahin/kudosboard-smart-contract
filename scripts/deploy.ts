import { ethers } from "hardhat";

async function main() {
  const KudosBoard = await ethers.getContractFactory("KudosBoard");
  const kudosBoard = await KudosBoard.deploy();

  await kudosBoard.waitForDeployment();

  const address = await kudosBoard.getAddress();
  console.log("KudosBoard deployed to:", address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});