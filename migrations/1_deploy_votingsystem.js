const contract = artifacts.require("VotingSystem");
module.exports = async function (deployer) {
  try {
    await deployer.deploy(contract);
  } catch (err) {
    console.error("Deployment failed:", err);
  }
};