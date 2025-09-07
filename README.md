
***

# README.md

# kipu-bank

## Descripción

KipuBank es un contrato inteligente que permite a los usuarios depositar y retirar fondos de manera segura. Incorpora límites máximos de depósito, eventos para rastrear operaciones y errores personalizados para manejo detallado de fallos.

## Instrucciones de despliegue

1. Asegurarse de tener instalado Solidity 0.8.19 o superior.
2. Usar un entorno compatible (como Remix, Hardhat, Truffle).
3. Compilar el contrato `KipuBank.sol`.
4. Desplegar en la red deseada, el constructor establecerá al que despliega como owner.

## Cómo interactuar con el contrato

- **deposit()**: Llamar esta función con el monto de Ether a depositar (máximo 5 ethers).
- **withdraw(uint256 amount)**: Permite retirar el monto solicitado si hay saldo suficiente.
- **balanceOf(address user)**: Consulta el saldo almacenado de una dirección.

El contrato adminstra balances individuales y emite eventos para depósitos y retiros, facilitando seguimiento en la blockchain.

***

Este ejemplo cumple todos los requisitos indicados del contrato y README para el repositorio kipu-bank.
