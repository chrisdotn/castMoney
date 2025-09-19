// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "lib/sim-idx-sol/src/Triggers.sol";
import "lib/sim-idx-sol/src/Context.sol";

function ClankerV2_0_0$Abi() pure returns (Abi memory) {
    return Abi("ClankerV2_0_0");
}
struct ClankerV2_0_0$AdminsFunctionInputs {
    address outArg0;
}

struct ClankerV2_0_0$AdminsFunctionOutputs {
    bool outArg0;
}

struct ClankerV2_0_0$AllowedPairedTokensFunctionInputs {
    address outArg0;
}

struct ClankerV2_0_0$AllowedPairedTokensFunctionOutputs {
    bool outArg0;
}

struct ClankerV2_0_0$ClaimRewardsFunctionInputs {
    address token;
}

struct ClankerV2_0_0$Clanker$PoolConfig {
    int24 tick;
    address pairedToken;
    uint24 devBuyFee;
}

struct ClankerV2_0_0$DeployTokenFunctionInputs {
    string _name;
    string _symbol;
    uint256 _supply;
    uint24 _fee;
    bytes32 _salt;
    address _deployer;
    uint256 _fid;
    string _image;
    string _castHash;
    ClankerV2_0_0$Clanker$PoolConfig _poolConfig;
}

struct ClankerV2_0_0$DeployTokenFunctionOutputs {
    address token;
    uint256 positionId;
}

struct ClankerV2_0_0$DeploymentInfoForTokenFunctionInputs {
    address outArg0;
}

struct ClankerV2_0_0$DeploymentInfoForTokenFunctionOutputs {
    address token;
    uint256 positionId;
    address locker;
}

struct ClankerV2_0_0$DeprecatedFunctionOutputs {
    bool outArg0;
}

struct ClankerV2_0_0$GetTokensDeployedByUserFunctionInputs {
    address user;
}

struct ClankerV2_0_0$Clanker$DeploymentInfo {
    address token;
    uint256 positionId;
    address locker;
}

struct ClankerV2_0_0$GetTokensDeployedByUserFunctionOutputs {
    ClankerV2_0_0$Clanker$DeploymentInfo[] outArg0;
}

struct ClankerV2_0_0$LiquidityLockerFunctionOutputs {
    address outArg0;
}

struct ClankerV2_0_0$OwnerFunctionOutputs {
    address outArg0;
}

struct ClankerV2_0_0$PositionManagerFunctionOutputs {
    address outArg0;
}

struct ClankerV2_0_0$SetAdminFunctionInputs {
    address admin;
    bool isAdmin;
}

struct ClankerV2_0_0$SetDeprecatedFunctionInputs {
    bool _deprecated;
}

struct ClankerV2_0_0$SwapRouterFunctionOutputs {
    address outArg0;
}

struct ClankerV2_0_0$ToggleAllowedPairedTokenFunctionInputs {
    address token;
    bool allowed;
}

struct ClankerV2_0_0$TokensDeployedByUsersFunctionInputs {
    address outArg0;
    uint256 outArg1;
}

struct ClankerV2_0_0$TokensDeployedByUsersFunctionOutputs {
    address token;
    uint256 positionId;
    address locker;
}

struct ClankerV2_0_0$TransferOwnershipFunctionInputs {
    address newOwner;
}

struct ClankerV2_0_0$UniswapV3FactoryFunctionOutputs {
    address outArg0;
}

struct ClankerV2_0_0$UpdateLiquidityLockerFunctionInputs {
    address newLocker;
}

struct ClankerV2_0_0$VersionFunctionOutputs {
    string outArg0;
}

struct ClankerV2_0_0$WethFunctionOutputs {
    address outArg0;
}

struct ClankerV2_0_0$OwnershipTransferredEventParams {
    address previousOwner;
    address newOwner;
}

struct ClankerV2_0_0$TokenCreatedEventParams {
    address tokenAddress;
    uint256 positionId;
    address deployer;
    uint256 fid;
    string name;
    string symbol;
    uint256 supply;
    address lockerAddress;
    string castHash;
}

abstract contract ClankerV2_0_0$OnOwnershipTransferredEvent {
    function onOwnershipTransferredEvent(EventContext memory ctx, ClankerV2_0_0$OwnershipTransferredEventParams memory inputs) virtual external;

    function triggerOnOwnershipTransferredEvent() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes32(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0),
            triggerType: TriggerType.EVENT,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onOwnershipTransferredEvent.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnTokenCreatedEvent {
    function onTokenCreatedEvent(EventContext memory ctx, ClankerV2_0_0$TokenCreatedEventParams memory inputs) virtual external;

    function triggerOnTokenCreatedEvent() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes32(0x0e9d60e5c5597233717659e7b39411e0a61e7177252521b9c6f515f75f6fef01),
            triggerType: TriggerType.EVENT,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onTokenCreatedEvent.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnAdminsFunction {
    function onAdminsFunction(FunctionContext memory ctx, ClankerV2_0_0$AdminsFunctionInputs memory inputs, ClankerV2_0_0$AdminsFunctionOutputs memory outputs) virtual external;

    function triggerOnAdminsFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x429b62e5),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onAdminsFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreAdminsFunction {
    function preAdminsFunction(PreFunctionContext memory ctx, ClankerV2_0_0$AdminsFunctionInputs memory inputs) virtual external;

    function triggerPreAdminsFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x429b62e5),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preAdminsFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnAllowedPairedTokensFunction {
    function onAllowedPairedTokensFunction(FunctionContext memory ctx, ClankerV2_0_0$AllowedPairedTokensFunctionInputs memory inputs, ClankerV2_0_0$AllowedPairedTokensFunctionOutputs memory outputs) virtual external;

    function triggerOnAllowedPairedTokensFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xe2363665),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onAllowedPairedTokensFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreAllowedPairedTokensFunction {
    function preAllowedPairedTokensFunction(PreFunctionContext memory ctx, ClankerV2_0_0$AllowedPairedTokensFunctionInputs memory inputs) virtual external;

    function triggerPreAllowedPairedTokensFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xe2363665),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preAllowedPairedTokensFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnClaimRewardsFunction {
    function onClaimRewardsFunction(FunctionContext memory ctx, ClankerV2_0_0$ClaimRewardsFunctionInputs memory inputs) virtual external;

    function triggerOnClaimRewardsFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xef5cfb8c),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onClaimRewardsFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreClaimRewardsFunction {
    function preClaimRewardsFunction(PreFunctionContext memory ctx, ClankerV2_0_0$ClaimRewardsFunctionInputs memory inputs) virtual external;

    function triggerPreClaimRewardsFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xef5cfb8c),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preClaimRewardsFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnDeployTokenFunction {
    function onDeployTokenFunction(FunctionContext memory ctx, ClankerV2_0_0$DeployTokenFunctionInputs memory inputs, ClankerV2_0_0$DeployTokenFunctionOutputs memory outputs) virtual external;

    function triggerOnDeployTokenFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x5e516dc3),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onDeployTokenFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreDeployTokenFunction {
    function preDeployTokenFunction(PreFunctionContext memory ctx, ClankerV2_0_0$DeployTokenFunctionInputs memory inputs) virtual external;

    function triggerPreDeployTokenFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x5e516dc3),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preDeployTokenFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnDeploymentInfoForTokenFunction {
    function onDeploymentInfoForTokenFunction(FunctionContext memory ctx, ClankerV2_0_0$DeploymentInfoForTokenFunctionInputs memory inputs, ClankerV2_0_0$DeploymentInfoForTokenFunctionOutputs memory outputs) virtual external;

    function triggerOnDeploymentInfoForTokenFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x06562980),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onDeploymentInfoForTokenFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreDeploymentInfoForTokenFunction {
    function preDeploymentInfoForTokenFunction(PreFunctionContext memory ctx, ClankerV2_0_0$DeploymentInfoForTokenFunctionInputs memory inputs) virtual external;

    function triggerPreDeploymentInfoForTokenFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x06562980),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preDeploymentInfoForTokenFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnDeprecatedFunction {
    function onDeprecatedFunction(FunctionContext memory ctx, ClankerV2_0_0$DeprecatedFunctionOutputs memory outputs) virtual external;

    function triggerOnDeprecatedFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x0e136b19),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onDeprecatedFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreDeprecatedFunction {
    function preDeprecatedFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreDeprecatedFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x0e136b19),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preDeprecatedFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnGetTokensDeployedByUserFunction {
    function onGetTokensDeployedByUserFunction(FunctionContext memory ctx, ClankerV2_0_0$GetTokensDeployedByUserFunctionInputs memory inputs, ClankerV2_0_0$GetTokensDeployedByUserFunctionOutputs memory outputs) virtual external;

    function triggerOnGetTokensDeployedByUserFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xbdef3679),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onGetTokensDeployedByUserFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreGetTokensDeployedByUserFunction {
    function preGetTokensDeployedByUserFunction(PreFunctionContext memory ctx, ClankerV2_0_0$GetTokensDeployedByUserFunctionInputs memory inputs) virtual external;

    function triggerPreGetTokensDeployedByUserFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xbdef3679),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preGetTokensDeployedByUserFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnLiquidityLockerFunction {
    function onLiquidityLockerFunction(FunctionContext memory ctx, ClankerV2_0_0$LiquidityLockerFunctionOutputs memory outputs) virtual external;

    function triggerOnLiquidityLockerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x9759164a),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onLiquidityLockerFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreLiquidityLockerFunction {
    function preLiquidityLockerFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreLiquidityLockerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x9759164a),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preLiquidityLockerFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnOwnerFunction {
    function onOwnerFunction(FunctionContext memory ctx, ClankerV2_0_0$OwnerFunctionOutputs memory outputs) virtual external;

    function triggerOnOwnerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x8da5cb5b),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onOwnerFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreOwnerFunction {
    function preOwnerFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreOwnerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x8da5cb5b),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preOwnerFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnPositionManagerFunction {
    function onPositionManagerFunction(FunctionContext memory ctx, ClankerV2_0_0$PositionManagerFunctionOutputs memory outputs) virtual external;

    function triggerOnPositionManagerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x791b98bc),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onPositionManagerFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PrePositionManagerFunction {
    function prePositionManagerFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPrePositionManagerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x791b98bc),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.prePositionManagerFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnRenounceOwnershipFunction {
    function onRenounceOwnershipFunction(FunctionContext memory ctx) virtual external;

    function triggerOnRenounceOwnershipFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x715018a6),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onRenounceOwnershipFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreRenounceOwnershipFunction {
    function preRenounceOwnershipFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreRenounceOwnershipFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x715018a6),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preRenounceOwnershipFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnSetAdminFunction {
    function onSetAdminFunction(FunctionContext memory ctx, ClankerV2_0_0$SetAdminFunctionInputs memory inputs) virtual external;

    function triggerOnSetAdminFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x4b0bddd2),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onSetAdminFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreSetAdminFunction {
    function preSetAdminFunction(PreFunctionContext memory ctx, ClankerV2_0_0$SetAdminFunctionInputs memory inputs) virtual external;

    function triggerPreSetAdminFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x4b0bddd2),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preSetAdminFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnSetDeprecatedFunction {
    function onSetDeprecatedFunction(FunctionContext memory ctx, ClankerV2_0_0$SetDeprecatedFunctionInputs memory inputs) virtual external;

    function triggerOnSetDeprecatedFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xd848dee7),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onSetDeprecatedFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreSetDeprecatedFunction {
    function preSetDeprecatedFunction(PreFunctionContext memory ctx, ClankerV2_0_0$SetDeprecatedFunctionInputs memory inputs) virtual external;

    function triggerPreSetDeprecatedFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xd848dee7),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preSetDeprecatedFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnSwapRouterFunction {
    function onSwapRouterFunction(FunctionContext memory ctx, ClankerV2_0_0$SwapRouterFunctionOutputs memory outputs) virtual external;

    function triggerOnSwapRouterFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xc31c9c07),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onSwapRouterFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreSwapRouterFunction {
    function preSwapRouterFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreSwapRouterFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xc31c9c07),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preSwapRouterFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnToggleAllowedPairedTokenFunction {
    function onToggleAllowedPairedTokenFunction(FunctionContext memory ctx, ClankerV2_0_0$ToggleAllowedPairedTokenFunctionInputs memory inputs) virtual external;

    function triggerOnToggleAllowedPairedTokenFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xd98b599e),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onToggleAllowedPairedTokenFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreToggleAllowedPairedTokenFunction {
    function preToggleAllowedPairedTokenFunction(PreFunctionContext memory ctx, ClankerV2_0_0$ToggleAllowedPairedTokenFunctionInputs memory inputs) virtual external;

    function triggerPreToggleAllowedPairedTokenFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xd98b599e),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preToggleAllowedPairedTokenFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnTokensDeployedByUsersFunction {
    function onTokensDeployedByUsersFunction(FunctionContext memory ctx, ClankerV2_0_0$TokensDeployedByUsersFunctionInputs memory inputs, ClankerV2_0_0$TokensDeployedByUsersFunctionOutputs memory outputs) virtual external;

    function triggerOnTokensDeployedByUsersFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x88aea872),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onTokensDeployedByUsersFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreTokensDeployedByUsersFunction {
    function preTokensDeployedByUsersFunction(PreFunctionContext memory ctx, ClankerV2_0_0$TokensDeployedByUsersFunctionInputs memory inputs) virtual external;

    function triggerPreTokensDeployedByUsersFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x88aea872),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preTokensDeployedByUsersFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnTransferOwnershipFunction {
    function onTransferOwnershipFunction(FunctionContext memory ctx, ClankerV2_0_0$TransferOwnershipFunctionInputs memory inputs) virtual external;

    function triggerOnTransferOwnershipFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xf2fde38b),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onTransferOwnershipFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreTransferOwnershipFunction {
    function preTransferOwnershipFunction(PreFunctionContext memory ctx, ClankerV2_0_0$TransferOwnershipFunctionInputs memory inputs) virtual external;

    function triggerPreTransferOwnershipFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0xf2fde38b),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preTransferOwnershipFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnUniswapV3FactoryFunction {
    function onUniswapV3FactoryFunction(FunctionContext memory ctx, ClankerV2_0_0$UniswapV3FactoryFunctionOutputs memory outputs) virtual external;

    function triggerOnUniswapV3FactoryFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x5b549182),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onUniswapV3FactoryFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreUniswapV3FactoryFunction {
    function preUniswapV3FactoryFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreUniswapV3FactoryFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x5b549182),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preUniswapV3FactoryFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnUpdateLiquidityLockerFunction {
    function onUpdateLiquidityLockerFunction(FunctionContext memory ctx, ClankerV2_0_0$UpdateLiquidityLockerFunctionInputs memory inputs) virtual external;

    function triggerOnUpdateLiquidityLockerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x9dbb8c9f),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onUpdateLiquidityLockerFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreUpdateLiquidityLockerFunction {
    function preUpdateLiquidityLockerFunction(PreFunctionContext memory ctx, ClankerV2_0_0$UpdateLiquidityLockerFunctionInputs memory inputs) virtual external;

    function triggerPreUpdateLiquidityLockerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x9dbb8c9f),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preUpdateLiquidityLockerFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnVersionFunction {
    function onVersionFunction(FunctionContext memory ctx, ClankerV2_0_0$VersionFunctionOutputs memory outputs) virtual external;

    function triggerOnVersionFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x54fd4d50),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onVersionFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreVersionFunction {
    function preVersionFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreVersionFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x54fd4d50),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preVersionFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$OnWethFunction {
    function onWethFunction(FunctionContext memory ctx, ClankerV2_0_0$WethFunctionOutputs memory outputs) virtual external;

    function triggerOnWethFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x3fc8cef3),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onWethFunction.selector
        });
    }
}

abstract contract ClankerV2_0_0$PreWethFunction {
    function preWethFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreWethFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV2_0_0",
            selector: bytes4(0x3fc8cef3),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preWethFunction.selector
        });
    }
}


struct ClankerV2_0_0$EmitAllEvents$OwnershipTransferred {
  address previousOwner;
  address newOwner;
}

struct ClankerV2_0_0$EmitAllEvents$TokenCreated {
  address tokenAddress;
  uint256 positionId;
  address deployer;
  uint256 fid;
  string name;
  string symbol;
  uint256 supply;
  address lockerAddress;
  string castHash;
}

contract ClankerV2_0_0$EmitAllEvents is
  ClankerV2_0_0$OnOwnershipTransferredEvent,
ClankerV2_0_0$OnTokenCreatedEvent
{
  event OwnershipTransferred(ClankerV2_0_0$EmitAllEvents$OwnershipTransferred);
  event TokenCreated(ClankerV2_0_0$EmitAllEvents$TokenCreated);

  function onOwnershipTransferredEvent(EventContext memory ctx, ClankerV2_0_0$OwnershipTransferredEventParams memory inputs) virtual external override {
    emit OwnershipTransferred(ClankerV2_0_0$EmitAllEvents$OwnershipTransferred(inputs.previousOwner, inputs.newOwner));
  }
function onTokenCreatedEvent(EventContext memory ctx, ClankerV2_0_0$TokenCreatedEventParams memory inputs) virtual external override {
    emit TokenCreated(ClankerV2_0_0$EmitAllEvents$TokenCreated(inputs.tokenAddress, inputs.positionId, inputs.deployer, inputs.fid, inputs.name, inputs.symbol, inputs.supply, inputs.lockerAddress, inputs.castHash));
  }

  function allTriggers() view external returns (Trigger[] memory) {
    Trigger[] memory triggers = new Trigger[](2);
    triggers[0] = this.triggerOnOwnershipTransferredEvent();
    triggers[1] = this.triggerOnTokenCreatedEvent();
    return triggers;
  }
}