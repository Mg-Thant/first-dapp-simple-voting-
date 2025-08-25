// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VotingSystem {
    struct Candidate {
        string name;
        uint256 votingCount;
    }   

    Candidate[] public candidates;
    mapping(address => bool) public hasVoted;
    mapping(address => bool) public hasRegistered;

    event CandidateRegistered(uint256 indexed id, string name);
    event Voted(address indexed voter);

    function registerCandidate(string calldata name) external {
        require(bytes(name).length > 0, "Name is required");
        candidates.push(Candidate({
            name: name,
            votingCount: 0
        }));
        hasRegistered[msg.sender] = true;
        emit CandidateRegistered(candidates.length - 1, name);
    }

    function vote(uint256 id) external {
        require(id < candidates.length, "Invalid candidate");
        require(!hasVoted[msg.sender], "This candidate is already voted!!!");

        hasVoted[msg.sender] = true;

        candidates[id].votingCount++;
        emit Voted(msg.sender);
    }

    function getCandidates() external view returns (Candidate[] memory) {
        if (candidates.length == 0) {
            Candidate[] memory emptyArray = new Candidate[](1);

            emptyArray[0] = Candidate({
                name: "Initial data for empty array",
                votingCount: 0
            });

            return emptyArray;
        }

        return candidates;
    }

    function getCandidateIsRegister() external view returns (bool) {
        return hasRegistered[msg.sender];
    }
}