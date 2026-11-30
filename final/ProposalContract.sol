// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

/// @title Final - Proposal voting contract with titles and a custom state calculation
contract ProposalContract {
    // ****************** Data ***********************

    // Owner
    address owner;

    uint256 private counter;

    struct Proposal {
        string title; // Short title of the proposal
        string description; // Description of the proposal
        uint256 approve; // Number of approve votes
        uint256 reject; // Number of reject votes
        uint256 pass; // Number of pass votes
        uint256 total_vote_to_end; // When the total votes in the proposal reaches this limit, proposal ends
        bool current_state; // This shows the current state of the proposal, meaning whether if passes of fails
        bool is_active; // This shows if others can vote to our contract
    }

    mapping(uint256 => Proposal) proposal_history; // Recordings of previous proposals

    address[] private voted_addresses;

    // Constructor
    constructor() {
        owner = msg.sender;
        voted_addresses.push(msg.sender);
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can do this");
        _;
    }

    modifier active() {
        require(proposal_history[counter].is_active == true, "There is no active proposal");
        _;
    }

    modifier newVoter(address _address) {
        require(!isVoted(_address), "Address has already voted");
        _;
    }

    // ****************** Execute Functions ***********************

    function setOwner(address new_owner) external onlyOwner {
        owner = new_owner;
    }

    function create(string calldata _title, string calldata _description, uint256 _total_vote_to_end) external onlyOwner {
        require(_total_vote_to_end > 0, "Vote limit must be greater than zero");
        require(counter == 0 || !proposal_history[counter].is_active, "Current proposal is still active");
        counter += 1;
        proposal_history[counter] = Proposal(_title, _description, 0, 0, 0, _total_vote_to_end, false, true);
    }

    /// @param choice 0 = pass, 1 = approve, 2 = reject
    function vote(uint8 choice) external active newVoter(msg.sender) {
        require(choice <= 2, "Invalid choice: use 0 (pass), 1 (approve) or 2 (reject)");

        Proposal storage proposal = proposal_history[counter];
        uint256 total_vote = proposal.approve + proposal.reject + proposal.pass;

        voted_addresses.push(msg.sender);

        if (choice == 1) {
            proposal.approve += 1;
        } else if (choice == 2) {
            proposal.reject += 1;
        } else {
            proposal.pass += 1;
        }
        proposal.current_state = calculateCurrentState();

        if (proposal.total_vote_to_end - total_vote == 1) {
            proposal.is_active = false;
            voted_addresses = [owner];
        }
    }

    function terminateProposal() external onlyOwner active {
        proposal_history[counter].is_active = false;
        voted_addresses = [owner];
    }

    /// Custom logic (Task 4):
    /// - "pass" votes count as abstentions and are not counted for or against.
    /// - A proposal succeeds only if approve votes are a strict majority of the
    ///   decisive votes (approve > reject) AND approve votes make up at least
    ///   40% of all votes cast, so a proposal with mostly abstentions cannot
    ///   pass with only a handful of approvals.
    function calculateCurrentState() private view returns(bool) {
        Proposal storage proposal = proposal_history[counter];

        uint256 approve = proposal.approve;
        uint256 reject = proposal.reject;
        uint256 total = approve + reject + proposal.pass;

        if (total == 0) {
            return false;
        }

        bool majority = approve > reject;
        bool enough_support = approve * 100 >= total * 40;

        return majority && enough_support;
    }

    // ****************** Query Functions ***********************

    function isVoted(address _address) public view returns (bool) {
        for (uint i = 0; i < voted_addresses.length; i++) {
            if (voted_addresses[i] == _address) {
                return true;
            }
        }
        return false;
    }

    function getCurrentProposal() external view returns(Proposal memory) {
        return proposal_history[counter];
    }

    function getProposal(uint256 number) external view returns(Proposal memory) {
        return proposal_history[number];
    }
}
