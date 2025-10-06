// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ProofOfExistence {
    // --- State Variables ---
    address public owner; // address that deployed the contract
    mapping(bytes32 => uint256) public proofs; // document hash => timestamp

    // --- Events ---
    event DocumentNotarized(address indexed sender, bytes32 indexed documentHash, uint256 timestamp);

    // --- Constructor ---
    constructor() {
        owner = msg.sender; // set the contract deployer as the owner
    }

    // --- Functions ---

    // Store a new document hash with timestamp
    function notarizeDocument(bytes32 _documentHash) public {
        // Check that the hash is not already notarized
        require(proofs[_documentHash] == 0, "Document already notarized");
        
        // Store the current block timestamp
        proofs[_documentHash] = block.timestamp;

        // Emit event
        emit DocumentNotarized(msg.sender, _documentHash, block.timestamp);
    }

    // Verify if a document hash has been notarized
    function verifyDocument(bytes32 _documentHash) public view returns (bool) {
        // Return true if the timestamp > 0
        return proofs[_documentHash] > 0;
    }
}
