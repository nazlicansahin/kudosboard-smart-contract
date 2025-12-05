// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract KudosBoard {
    struct Kudos {
        address from;
        string message;
        uint256 amount;
        uint256 timestamp;
    }

    mapping(address => Kudos[]) private kudosReceived;

    event KudosSent(
        address indexed from,
        address indexed to,
        uint256 amount,
        string message,
        uint256 timestamp
    );

    function sendKudos(
        address _to,
        uint256 _amount,
        string calldata _message
    ) external {
        require(_to != address(0), "Invalid recipient");
        require(_to != msg.sender, "Cannot send kudos to yourself");
        require(_amount > 0, "Amount must be greater than 0");

        Kudos memory newKudos = Kudos({
            from: msg.sender,
            message: _message,
            amount: _amount,
            timestamp: block.timestamp
        });

        kudosReceived[_to].push(newKudos);

        emit KudosSent(
            msg.sender,
            _to,
            _amount,
            _message,
            block.timestamp
        );
    }

    function getKudosFor(address _user)
        external
        view
        returns (Kudos[] memory)
    {
        return kudosReceived[_user];
    }

    function getKudosCount(address _user) external view returns (uint256) {
        return kudosReceived[_user].length;
    }
}