# McLaren P1 Fractional Ownership Token (MP1)

A fractional ownership tokenisation scheme for a McLaren P1 hypercar (Chassis: 001), implemented as an ERC-20 token on the Ethereum Sepolia testnet.

## Overview

This smart contract tokenises a McLaren P1 hypercar into 3,000,000 fungible ERC-20 tokens, each representing $1 of ownership interest in the underlying vehicle. The design enables fractional ownership, global market access, and on-chain liquidity for an otherwise illiquid, high-value physical asset.

## Contract Details

| Field | Value |
|---|---|
| Contract Address | `0xebaaa8FaE70787DB7d51e322C54097cFe27601eD` |
| Network | Sepolia Testnet |
| Token Name | McLaren P1 Token (Chassis: 001) |
| Token Symbol | P1001 |
| Total Supply | 3,000,000 units |
| Asset Valuation | $3,000,000 USD |
| Token Standard | ERC-20 |

## Functions

- `updateValuation(uint256)` — Owner updates the on-chain asset valuation after professional appraisal
- `redeem(uint256)` — Token holders burn their tokens upon exit or asset liquidation

## Deployment

Compiled and deployed using [Remix IDE](https://remix.ethereum.org) with OpenZeppelin ERC-20 and Ownable libraries.

## Coursework Context

This contract was developed as part of the Individual Coursework for IFTE0007 Decentralised Finance and Blockchain at University College London (UCL).
