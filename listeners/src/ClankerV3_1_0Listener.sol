// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "sim-idx-generated/Generated.sol";

/// Index TokenCreated events from the ClankerV3_1_0 contract on Ethereum
/// To hook on more events, specify that this listener should implement that interface and follow the compiler errors.
contract ClankerV3_1_0Listener is ClankerV3_1_0$OnTokenCreatedEvent {
    /// Emitted events are indexed.

    struct ClankerTokenCreatedV3_1_0Data {
        address tokenAddress;
        address creatorAdmin;
        address interfaceAdmin;
        address creatorRewardRecipient;
        address interfaceRewardRecipient;
        uint256 positionId;
        string name;
        string symbol;
        int24 startingTickIfToken0IsNewToken;
        string metadata;
        uint256 amountTokensBought;
        uint256 vaultDuration;
        uint8 vaultPercentage;
        address msgSender;
        bytes32 txHash;
    }

    event ClankerTokenCreatedV3_1_0(ClankerTokenCreatedV3_1_0Data);

    /// The handler called whenever the ClankerV3_1_0 TokenCreated event is emitted.
    /// Within here you write your indexing specific logic (e.g., call out to other contracts to get more information).
    /// The only requirement for handlers is that they have the correct signature, but usually you will use generated interfaces to help write them.
    function onTokenCreatedEvent(
        EventContext memory ctx,
        ClankerV3_1_0$TokenCreatedEventParams memory inputs
    ) external override {
        ClankerTokenCreatedV3_1_0Data memory data = ClankerTokenCreatedV3_1_0Data({
            tokenAddress: inputs.tokenAddress,
            creatorAdmin: inputs.creatorAdmin,
            interfaceAdmin: inputs.interfaceAdmin,
            creatorRewardRecipient: inputs.creatorRewardRecipient,
            interfaceRewardRecipient: inputs.interfaceRewardRecipient,
            positionId: inputs.positionId,
            name: inputs.name,
            symbol: inputs.symbol,
            startingTickIfToken0IsNewToken: inputs
                .startingTickIfToken0IsNewToken,
            metadata: inputs.metadata,
            amountTokensBought: inputs.amountTokensBought,
            vaultDuration: inputs.vaultDuration,
            vaultPercentage: inputs.vaultPercentage,
            msgSender: inputs.msgSender,
            txHash: ctx.txn.hash()
        });

        emit ClankerTokenCreatedV3_1_0(data);
    }
}
