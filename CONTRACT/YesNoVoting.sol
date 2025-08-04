// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract YesNoVoting {
    // The question being voted on
    string public proposal;

    // Track vote count: true => yes votes, false => no votes
    mapping(bool => uint) public voteCount;

    // Track who has already voted
    mapping(address => bool) public hasVoted;

    // Address of the contract owner
    address public owner;

    // Event emitted when someone votes
    event Voted(address indexed voter, bool choice);

    // Constructor to initialize the proposal question
    constructor(string memory _proposal) {
        proposal = _proposal;
        owner = msg.sender;
    }

    // Modifier to ensure a user only votes once
    modifier onlyOnce() {
        require(!hasVoted[msg.sender], "You have already voted.");
        _;
    }

    // Function to vote (true = yes, false = no)
    function vote(bool _choice) public onlyOnce {
        voteCount[_choice] += 1;
        hasVoted[msg.sender] = true;

        emit Voted(msg.sender, _choice);
    }

    // Function to get the current result
    function getResult() public view returns (string memory) {
        if (voteCount[true] > voteCount[false]) {
            return "Yes is winning";
        } else if (voteCount[false] > voteCount[true]) {
            return "No is winning";
        } else {
            return "It's a tie";
        }
    }

    // Function to get total votes
    function totalVotes() public view returns (uint) {
        return voteCount[true] + voteCount[false];
    }
}
