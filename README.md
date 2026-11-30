# Rise In – Solidity Fundamentals

Homework solutions for the [Rise In Solidity Fundamentals](https://www.risein.com/courses/solidity-fundamentals) course.

| Folder | Task |
|---|---|
| [`task-1`](task-1/Counter.sol) | Counter contract with a new `get_description()` query function |
| [`task-2`](task-2/ProposalContract.sol) | `Proposal` struct extended with a `title` field |
| [`task-3`](task-3/ProposalContract.sol) | `create()` takes the title as a parameter |
| [`task-4`](task-4/ProposalContract.sol) | Own logic for `calculateCurrentState()` |
| [`final`](final/ProposalContract.sol) | Final, fully functioning proposal contract |

All contracts compile with `solc 0.8.18` without errors or warnings.

## Custom state calculation (Task 4)

- `pass` votes count as abstentions.
- A proposal succeeds only if `approve > reject` **and** approve votes make up at least 40 % of all votes cast.

## Final contract – usage

1. Deploy `final/ProposalContract.sol` (no constructor arguments). The deployer becomes the owner.
2. Owner: `create(title, description, total_vote_to_end)`.
3. Other addresses: `vote(choice)` with `0` = pass, `1` = approve, `2` = reject. Each address can vote once per proposal.
4. The proposal ends automatically when `total_vote_to_end` votes are reached, or the owner calls `terminateProposal()`.
5. Read state with `getCurrentProposal()` / `getProposal(id)`.

## Testnet deployment

The final contract is deployed and verified (exact match) on **Ethereum Sepolia** (chain id 11155111).

| | |
|---|---|
| Contract address | [`0x094141f19C86a719b9B4feBd006363c2b04a9911`](https://sepolia.etherscan.io/address/0x094141f19C86a719b9B4feBd006363c2b04a9911) |
| Deployer wallet | [`0x5903d3D989fEAED3dF964d081c5355b0394c3d7f`](https://sepolia.etherscan.io/address/0x5903d3D989fEAED3dF964d081c5355b0394c3d7f) |
| Deployment tx | [`0x82f0efd2…44e76`](https://sepolia.etherscan.io/tx/0x82f0efd2b6c39add12fdc596092ae923a26c6c009c61c6e22168f98115744e76) |
| Blockscout | [verified source](https://eth-sepolia.blockscout.com/address/0x094141f19C86a719b9B4feBd006363c2b04a9911?tab=contract) |
