
// SPDX-License-Identifier: MIT

pragma solidity ^0.8.28;


/*
    Buy me a cup of coffee
    Different people come and deposite 0.001 Ether which the owner can withdraw later
*/ 

contract Coffee {

    address public owner;
    uint256 public coffeePrice = 0.001 ether;
    mapping(address => uint256)  public coffeesBrought;

    // Deposit event
    event CoffeePurchased(address indexed buyer, uint256 quantity, uint256 amount);

    // Withdrawl event
    event FundsWithdrawn(address indexed owner, uint256 amount);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOnwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    // Function to buy a cup of coffee
    // Function to withdraw a said amount
    // Function to get contract balance

    function buyCoffee(uint256 quantity) external payable {

            require(quantity > 0, "Quantity should be atleast 1");

            uint256 totalCost = coffeePrice * quantity;

            require(totalCost == msg.value, "The amount and quantity do not match");

            coffeesBrought[msg.sender] += quantity;

            emit CoffeePurchased(msg.sender, quantity, totalCost); 


    }

    function withdraw() external onlyOnwner{

        uint256 balance = address(this).balance;

        require(balance > 0, "No coffee has been brought");

        // payable(owner).transfer(balance);
        (bool success, ) = owner.call{value: balance}("");

        require(success, "Transfer failed");

        emit FundsWithdrawn(owner, balance);
    }

    function getContractBalance() external view returns (uint256) {

        return address(this).balance;
    }
}
