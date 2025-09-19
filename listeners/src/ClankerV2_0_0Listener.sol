// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "sim-idx-generated/Generated.sol";

/// Index TokenCreated events from the ClankerV2_0_0 contract on Ethereum
/// To hook on more events, specify that this listener should implement that interface and follow the compiler errors.
contract ClankerV2_0_0Listener is ClankerV2_0_0$OnTokenCreatedEvent {
    /// Emitted events are indexed.
    /// To change the data which is indexed, modify the event or add more events.
    event ClankerTokenCreatedV2_0_0(
        address tokenAddress,
        uint256 positionId,
        address deployer,
        uint256 fid,
        string name,
        string symbol,
        uint256 supply,
        address lockerAddress,
        string castHash, 
        bytes32 txHash
    );

    /// The handler called whenever the ClankerV2_0_0 TokenCreated event is emitted.
    /// Within here you write your indexing specific logic (e.g., call out to other contracts to get more information).
    /// The only requirement for handlers is that they have the correct signature, but usually you will use generated interfaces to help write them.
    function onTokenCreatedEvent(
        EventContext memory ctx,
        ClankerV2_0_0$TokenCreatedEventParams memory inputs
    ) external override {
        emit ClankerTokenCreatedV2_0_0(
            inputs.tokenAddress,
            inputs.positionId,
            inputs.deployer,
            inputs.fid,
            inputs.name,
            inputs.symbol,
            inputs.supply,
            inputs.lockerAddress,
            inputs.castHash,
            ctx.txn.hash()
        );
    }
}
