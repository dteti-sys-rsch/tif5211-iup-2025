// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ProofOfExistence {
    // --- State Variables ---
    address public owner; // The address that deployed the contract
    mapping(bytes32 => uint256) public proofs; // Maps document hash to timestamp

    // --- Events ---
    event DocumentNotarized(address indexed by, bytes32 indexed documentHash, uint256 timestamp);

    // --- Constructor ---
    constructor() {
        owner = msg.sender; 
    }

    // --- Functions ---
    function notarizeDocument(bytes32 _documentHash) external {
        require(_documentHash != bytes32(0), "Invalid document hash");
        require(proofs[_documentHash] == 0, "Document already notarized");

        proofs[_documentHash] = block.timestamp; // Record notarization time

        emit DocumentNotarized(msg.sender, _documentHash, block.timestamp);
    }

    function verifyDocument(bytes32 _documentHash) external view returns (bool) {
        return proofs[_documentHash] > 0;
    }
}
