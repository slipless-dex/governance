<div align="center">
  <a href="https://slipless.xyz">
    <img src=".github/logo.svg" width="140" alt="Slipless" />
  </a>
</div>

<h1 align="center">@slipless/governance</h1>

<p align="center"><strong>SLIP token + OZ Governor + Timelock with Slipless-tuned quorum and thresholds.</strong></p>

<p align="center">
  <a href="https://github.com/slipless-dex/governance/actions"><img alt="CI" src="https://img.shields.io/github/actions/workflow/status/slipless-dex/governance/ci.yml?branch=main&style=flat-square&color=5cd8ff&label=ci"></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-MIT-ff6bdb?style=flat-square"></a>
  
</p>

<p align="center">
  <a href="https://slipless.xyz">Site</a> &middot;
  <a href="https://app.slipless.xyz">App</a> &middot;
  <a href="https://docs.slipless.xyz">Docs</a> &middot;
  <a href="https://twitter.com/slipless">Twitter</a>
</p>

---

On-chain governance for Slipless. Three contracts:

| Contract | Role |
| -------- | ---- |
| `SlipplessToken.sol` | ERC20 + Permit + Votes governance token. |
| `SlipplessGovernor.sol` | OZ Governor with 4% quorum, 100k proposal threshold, 5-day voting. |
| `TimelockController` (OZ) | 2-day execution delay; sole owner of upgradable contracts. |

## Bootstrap order

1. Deploy `TimelockController(2 days, [], [], deployer)`.
2. Deploy `SlipplessToken(timelock, 1_000_000_000e18)`.
3. Deploy `SlipplessGovernor(token, timelock)`.
4. Grant `PROPOSER_ROLE` and `EXECUTOR_ROLE` on the timelock to the governor.
5. Renounce admin role on the timelock from the deployer.

## License

MIT © Slipless Labs
