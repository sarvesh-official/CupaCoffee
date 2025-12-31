import { HardhatUserConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-toolbox";
import {configDotenv} from "dotenv";

configDotenv();


const { ALCHEMY_API_KEY, SEPOLIA_PRIVATE_KEY } = process.env;


const config: HardhatUserConfig = {
  solidity: "0.8.28",
  networks: {
    sepolia : {
      url: `https://eth-mainnet.g.alchemy.com/v2/${ALCHEMY_API_KEY}`,
      accounts: [`${SEPOLIA_PRIVATE_KEY}`]
    }
  }

  
};

export default config;
