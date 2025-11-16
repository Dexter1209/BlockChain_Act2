// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract SimplePlayerStats {
    string public playerName = "Ash";
    uint256 public playerScore = 123;
    uint256 public playerLevel = 10;
    bool public playerLife = true;
    string public statusMessage;

    constructor() {
        updateStatusMessage();
    }

    function updateStats(uint256 _newScore, uint256 _newLevel, bool _isAlive) public {
        
        playerScore = _newScore;
        playerLevel = _newLevel;
        playerLife = _isAlive;

        updateStatusMessage();
    }
    function updateStatusMessage() internal {
        if (playerLife) {
            statusMessage = "Player is alive!";
        } else {
            statusMessage = "Player is defeated...";
        }
    }
    function getScoreAndLevel() 
        public 
        view 
        returns (uint256 score, uint256 level) 
    {
        return (playerScore, playerLevel);
    }
}