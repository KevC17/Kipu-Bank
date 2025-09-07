// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract KipuBank{
    address public immutable owner;
    uint256 public constant MAX_DEPOSIT = 5 ether;

    // Variables de almacenamiento
    mapping(address => uint256) private balances;
    uint256 private totalDeposited;

    // Eventos
    event Deposit(address indexed sender, uint256 amount);
    event Withdrawal(address indexed receiver, uint256 amount);

    // Errores personalizados
    error InsufficientBalance(uint256 requested, uint256 available);
    error ExceedsMaxDeposit(uint256 amount);

    // Constructor
    constructor() {
        owner = msg.sender;
    }

    // Modificador para soloOwner
    modifier onlyOwner() {
        require(msg.sender == owner, "Solo el owner puede ejecutar esta funcion");
        _;
    }

    // Función external payable para depositar fondos
    function deposit() external payable {
        if (msg.value > MAX_DEPOSIT) {
            revert ExceedsMaxDeposit(msg.value);
        }
        balances[msg.sender] += msg.value;
        totalDeposited += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    // Función privada para restar saldo (usada internamente)
    function _deductBalance(address user, uint256 amount) private {
        if (balances[user] < amount) {
            revert InsufficientBalance(amount, balances[user]);
        }
        balances[user] -= amount;
    }

    // Función external para retirar fondos
    function withdraw(uint256 amount) external {
        _deductBalance(msg.sender, amount);
        payable(msg.sender).transfer(amount);
        emit Withdrawal(msg.sender, amount);
    }

    // Función external view para consultar saldo
    function balanceOf(address user) external view returns (uint256) {
        return balances[user];
    }
}