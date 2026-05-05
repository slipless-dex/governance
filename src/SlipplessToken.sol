// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Permit} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";
import {ERC20Votes} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol";
import {Nonces} from "@openzeppelin/contracts/utils/Nonces.sol";

/**
 * @title SlipplessToken (SLIP)
 * @notice Governance + fee-discount token for the Slipless protocol.
 *         Inherits ERC20Votes for snapshot-based voting (used by SlipplessGovernor)
 *         and ERC20Permit for gas-free approvals.
 *
 *         Initial supply minted to the timelock, which controls subsequent
 *         emissions via on-chain proposals.
 */
contract SlipplessToken is ERC20, ERC20Permit, ERC20Votes {
    constructor(address treasury, uint256 initialSupply)
        ERC20("Slipless", "SLIP")
        ERC20Permit("Slipless")
    {
        _mint(treasury, initialSupply);
    }

    // OZ overload disambiguation.
    function _update(address from, address to, uint256 value) internal override(ERC20, ERC20Votes) {
        super._update(from, to, value);
    }

    function nonces(address owner) public view override(ERC20Permit, Nonces) returns (uint256) {
        return super.nonces(owner);
    }
}
