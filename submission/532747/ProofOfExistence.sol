// SPDX-License-Identifier: Unlicence
pragma solidity ^0.8.20;

/**
 * @notice This contract allows users to notarize documents by storing their hash
 * on the blockchain, creating a permanent, timestamped proof of existence.
 */

contract ContractAlpha {
    // --- State Variables ---

    address private owner;

    mapping(bytes32 => uint256) public  proofs;

    // --- Events ---

    /**
    * @notice Emitted when a new document is successfully notarized.
    */
    event DocumentNotarized(
        address indexed  _user,
        bytes32 _message,
        uint256 _timestamp
    );

    // --- Functions ---

    /**
    * @notice The constructor is called only once when the contract is deployed.
    * It sets the deployer's address as the owner of the contract.
    */

    constructor(){
        owner = msg.sender;
    }

    function notarizeDocument(bytes32 _documentHash) public {
        // Check if the document has already been notarized.
        // Values that are not set in the mapping are zero, hence check if timestamp == 0
        require(proofs[_documentHash] == 0, "Proof already exists for this document."); 

        // Store the current block's timestamp in the mapping.
        proofs[_documentHash] = block.timestamp;

        // Emit an event to log the notarization.
        emit DocumentNotarized(msg.sender, _documentHash, proofs[_documentHash]);

    }

    function verifyDocument(bytes32 _documentHash) public view returns (bool) {
        // If a timestamp does exist then its value will be greater than 0.
        return proofs[_documentHash] > 0;
    }

}