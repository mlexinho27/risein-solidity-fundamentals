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

_Contract address: to be added after deployment._
