import { ethers } from "hardhat";

async function main() {
  const Coffee = await ethers.getContractFactory("Coffee");
  const [deployer] = await ethers.getSigners();
  console.log("Deploying contracts with the account:", deployer.address);
  
  const coffee = await Coffee.deploy();
  await coffee.waitForDeployment();
  console.log(`Coffee deployed to: ${coffee.target}`);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});