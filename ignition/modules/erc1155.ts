import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("ERC1155Module", (m) => {
  const erc = m.contract("ERC1155",["NFT","NTC"]);


  return { erc };
});
