// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.19;

contract MolochRageQuit {
    struct Proposal {
        address proposer;
        address contractAddr;
        bytes data;
        uint256 votes;
        uint256 deadline;
        bool executed;
        mapping(address => bool) voted;
    }

    mapping(uint256 => Proposal) public proposals;
    mapping(address => bool) public isMember;
    mapping(address => uint256) public shares;

    uint256 public totalShares;
    uint256 public proposalCount;

    event ProposalCreated(uint256 proposalId, address proposer, address contractAddr, bytes data, uint256 deadline);
    event MemberAdded(address newMember);
    event Voted(uint256 proposalId, address member);
    event ProposalExecuted(uint256 proposalId);
    event RageQuit(address member, uint256 returnedETH);

    modifier onlyMember() {
        require(isMember[msg.sender], "Not a member");
        _;
    }

    modifier onlySelf() {
        require(msg.sender == address(this), "Not authorized");
        _;
    }

    constructor(uint256 _shares) {
        isMember[msg.sender] = true;
        shares[msg.sender] = _shares;
        totalShares = _shares;
    }

    function propose(address contractToCall, bytes calldata data, uint256 deadline) external onlyMember {
        require(contractToCall != address(0), "Invalid contract address");
        require(deadline > block.timestamp, "Invalid deadline");

        proposalCount++;
        Proposal storage newProposal = proposals[proposalCount];
        newProposal.proposer = msg.sender;
        newProposal.contractAddr = contractToCall;
        newProposal.data = data;
        newProposal.deadline = deadline;
        newProposal.executed = false;

        emit ProposalCreated(proposalCount, msg.sender, contractToCall, data, deadline);
    }

    function addMember(address newMember, uint256 _shares) external onlySelf {
        isMember[newMember] = true;
        shares[newMember] = _shares;
        totalShares += _shares;

        emit MemberAdded(newMember);
    }

    function vote(uint256 proposalId) external onlyMember {
        Proposal storage proposal = proposals[proposalId];
        require(proposal.proposer != address(0), "Proposal does not exist");
        require(!proposal.voted[msg.sender], "Already voted");
        require(block.timestamp <= proposal.deadline, "Voting period ended");
        proposal.voted[msg.sender] = true;
        proposal.votes += shares[msg.sender];

        emit Voted(proposalId, msg.sender);
    }

    function executeProposal(uint256 proposalId) external {
        Proposal storage proposal = proposals[proposalId];
        require(proposal.proposer != address(0), "Proposal does not exist");
        require(block.timestamp >= proposal.deadline, "Deadline not reached");
        require(!proposal.executed, "Proposal already executed");

        // For this challenge, we'll consider majority as > 50% of total shares
        // In a real DAO, this might be more complex
        require(proposal.votes > totalShares / 2, "Proposal not approved");

        proposal.executed = true;

        // Execute the proposal
        (bool success,) = proposal.contractAddr.call(proposal.data);
        require(success, "Execution failed");

        emit ProposalExecuted(proposalId);
    }

    function rageQuit() external onlyMember {
        uint256 memberShares = shares[msg.sender];
        require(memberShares > 0, "No shares to quit with");

        // Calculate ETH to return
        uint256 ethToReturn = (address(this).balance * memberShares) / totalShares;

        // Update share records
        isMember[msg.sender] = false;
        totalShares -= memberShares;
        shares[msg.sender] = 0;
        // Transfer ETH
        payable(msg.sender).transfer(ethToReturn);
        emit RageQuit(msg.sender, ethToReturn);
    }

    function getProposal(uint256 proposalId)
        external
        view
        returns (address proposer, address contractAddr, bytes memory data, uint256 votes, uint256 deadline)
    {
        Proposal storage proposal = proposals[proposalId];
        require(proposal.proposer != address(0), "Proposal does not exist");

        return (proposal.proposer, proposal.contractAddr, proposal.data, proposal.votes, proposal.deadline);
    }

    // 添加接收ETH的函数
    receive() external payable { }
}
