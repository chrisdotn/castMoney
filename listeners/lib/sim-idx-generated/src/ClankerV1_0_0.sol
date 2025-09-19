// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "lib/sim-idx-sol/src/Triggers.sol";
import "lib/sim-idx-sol/src/Context.sol";

function ClankerV1_0_0$Abi() pure returns (Abi memory) {
    return Abi("ClankerV1_0_0");
}
struct ClankerV1_0_0$BundleFeeSwitchFunctionOutputs {
    bool outArg0;
}

struct ClankerV1_0_0$DefaultLockingPeriodFunctionOutputs {
    uint64 outArg0;
}

struct ClankerV1_0_0$DeployTokenFunctionInputs {
    string _name;
    string _symbol;
    uint256 _supply;
    int24 _initialTick;
    uint24 _fee;
    bytes32 _salt;
    address _deployer;
    uint256 _fid;
    string _image;
    string _castHash;
}

struct ClankerV1_0_0$DeployTokenFunctionOutputs {
    address token;
    uint256 tokenId;
}

struct ClankerV1_0_0$DeprecatedFunctionOutputs {
    bool outArg0;
}

struct ClankerV1_0_0$GenerateSaltFunctionInputs {
    address deployer;
    uint256 fid;
    string name;
    string symbol;
    string image;
    string castHash;
    uint256 supply;
}

struct ClankerV1_0_0$GenerateSaltFunctionOutputs {
    bytes32 salt;
    address token;
}

struct ClankerV1_0_0$InitialSwapTokensFunctionInputs {
    address token;
    uint24 _fee;
}

struct ClankerV1_0_0$LiquidityLockerFunctionOutputs {
    address outArg0;
}

struct ClankerV1_0_0$LpFeesCutFunctionOutputs {
    uint8 outArg0;
}

struct ClankerV1_0_0$OwnerFunctionOutputs {
    address outArg0;
}

struct ClankerV1_0_0$PositionManagerFunctionOutputs {
    address outArg0;
}

struct ClankerV1_0_0$PredictTokenFunctionInputs {
    address deployer;
    uint256 fid;
    string name;
    string symbol;
    string image;
    string castHash;
    uint256 supply;
    bytes32 salt;
}

struct ClankerV1_0_0$PredictTokenFunctionOutputs {
    address outArg0;
}

struct ClankerV1_0_0$ProtocolCutFunctionOutputs {
    uint8 outArg0;
}

struct ClankerV1_0_0$SetDeprecatedFunctionInputs {
    bool _deprecated;
}

struct ClankerV1_0_0$SwapRouterFunctionOutputs {
    address outArg0;
}

struct ClankerV1_0_0$TaxCollectorFunctionOutputs {
    address outArg0;
}

struct ClankerV1_0_0$TaxRateFunctionOutputs {
    uint8 outArg0;
}

struct ClankerV1_0_0$ToggleBundleFeeSwitchFunctionInputs {
    bool _enabled;
}

struct ClankerV1_0_0$TransferOwnershipFunctionInputs {
    address newOwner;
}

struct ClankerV1_0_0$UniswapV3FactoryFunctionOutputs {
    address outArg0;
}

struct ClankerV1_0_0$UpdateDefaultLockingPeriodFunctionInputs {
    uint64 newPeriod;
}

struct ClankerV1_0_0$UpdateLiquidityLockerFunctionInputs {
    address newLocker;
}

struct ClankerV1_0_0$UpdateProtocolFeesFunctionInputs {
    uint8 newFee;
}

struct ClankerV1_0_0$UpdateTaxCollectorFunctionInputs {
    address newCollector;
}

struct ClankerV1_0_0$UpdateTaxRateFunctionInputs {
    uint8 newRate;
}

struct ClankerV1_0_0$WethFunctionOutputs {
    address outArg0;
}

struct ClankerV1_0_0$OwnershipTransferredEventParams {
    address previousOwner;
    address newOwner;
}

struct ClankerV1_0_0$TokenCreatedEventParams {
    address tokenAddress;
    uint256 lpNftId;
    address deployer;
    uint256 fid;
    string name;
    string symbol;
    uint256 supply;
    address lockerAddress;
    string castHash;
}

abstract contract ClankerV1_0_0$OnOwnershipTransferredEvent {
    function onOwnershipTransferredEvent(EventContext memory ctx, ClankerV1_0_0$OwnershipTransferredEventParams memory inputs) virtual external;

    function triggerOnOwnershipTransferredEvent() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes32(0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0),
            triggerType: TriggerType.EVENT,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onOwnershipTransferredEvent.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnTokenCreatedEvent {
    function onTokenCreatedEvent(EventContext memory ctx, ClankerV1_0_0$TokenCreatedEventParams memory inputs) virtual external;

    function triggerOnTokenCreatedEvent() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes32(0x0e9d60e5c5597233717659e7b39411e0a61e7177252521b9c6f515f75f6fef01),
            triggerType: TriggerType.EVENT,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onTokenCreatedEvent.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnBundleFeeSwitchFunction {
    function onBundleFeeSwitchFunction(FunctionContext memory ctx, ClankerV1_0_0$BundleFeeSwitchFunctionOutputs memory outputs) virtual external;

    function triggerOnBundleFeeSwitchFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x7ebdf9ab),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onBundleFeeSwitchFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreBundleFeeSwitchFunction {
    function preBundleFeeSwitchFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreBundleFeeSwitchFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x7ebdf9ab),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preBundleFeeSwitchFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnDefaultLockingPeriodFunction {
    function onDefaultLockingPeriodFunction(FunctionContext memory ctx, ClankerV1_0_0$DefaultLockingPeriodFunctionOutputs memory outputs) virtual external;

    function triggerOnDefaultLockingPeriodFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xd406d751),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onDefaultLockingPeriodFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreDefaultLockingPeriodFunction {
    function preDefaultLockingPeriodFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreDefaultLockingPeriodFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xd406d751),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preDefaultLockingPeriodFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnDeployTokenFunction {
    function onDeployTokenFunction(FunctionContext memory ctx, ClankerV1_0_0$DeployTokenFunctionInputs memory inputs, ClankerV1_0_0$DeployTokenFunctionOutputs memory outputs) virtual external;

    function triggerOnDeployTokenFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xed7ce084),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onDeployTokenFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreDeployTokenFunction {
    function preDeployTokenFunction(PreFunctionContext memory ctx, ClankerV1_0_0$DeployTokenFunctionInputs memory inputs) virtual external;

    function triggerPreDeployTokenFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xed7ce084),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preDeployTokenFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnDeprecatedFunction {
    function onDeprecatedFunction(FunctionContext memory ctx, ClankerV1_0_0$DeprecatedFunctionOutputs memory outputs) virtual external;

    function triggerOnDeprecatedFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x0e136b19),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onDeprecatedFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreDeprecatedFunction {
    function preDeprecatedFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreDeprecatedFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x0e136b19),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preDeprecatedFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnGenerateSaltFunction {
    function onGenerateSaltFunction(FunctionContext memory ctx, ClankerV1_0_0$GenerateSaltFunctionInputs memory inputs, ClankerV1_0_0$GenerateSaltFunctionOutputs memory outputs) virtual external;

    function triggerOnGenerateSaltFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x9a5e8960),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onGenerateSaltFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreGenerateSaltFunction {
    function preGenerateSaltFunction(PreFunctionContext memory ctx, ClankerV1_0_0$GenerateSaltFunctionInputs memory inputs) virtual external;

    function triggerPreGenerateSaltFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x9a5e8960),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preGenerateSaltFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnInitialSwapTokensFunction {
    function onInitialSwapTokensFunction(FunctionContext memory ctx, ClankerV1_0_0$InitialSwapTokensFunctionInputs memory inputs) virtual external;

    function triggerOnInitialSwapTokensFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x10f3577e),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onInitialSwapTokensFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreInitialSwapTokensFunction {
    function preInitialSwapTokensFunction(PreFunctionContext memory ctx, ClankerV1_0_0$InitialSwapTokensFunctionInputs memory inputs) virtual external;

    function triggerPreInitialSwapTokensFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x10f3577e),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preInitialSwapTokensFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnLiquidityLockerFunction {
    function onLiquidityLockerFunction(FunctionContext memory ctx, ClankerV1_0_0$LiquidityLockerFunctionOutputs memory outputs) virtual external;

    function triggerOnLiquidityLockerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x9759164a),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onLiquidityLockerFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreLiquidityLockerFunction {
    function preLiquidityLockerFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreLiquidityLockerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x9759164a),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preLiquidityLockerFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnLpFeesCutFunction {
    function onLpFeesCutFunction(FunctionContext memory ctx, ClankerV1_0_0$LpFeesCutFunctionOutputs memory outputs) virtual external;

    function triggerOnLpFeesCutFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x57aa0201),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onLpFeesCutFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreLpFeesCutFunction {
    function preLpFeesCutFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreLpFeesCutFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x57aa0201),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preLpFeesCutFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnOwnerFunction {
    function onOwnerFunction(FunctionContext memory ctx, ClankerV1_0_0$OwnerFunctionOutputs memory outputs) virtual external;

    function triggerOnOwnerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x8da5cb5b),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onOwnerFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreOwnerFunction {
    function preOwnerFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreOwnerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x8da5cb5b),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preOwnerFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnPositionManagerFunction {
    function onPositionManagerFunction(FunctionContext memory ctx, ClankerV1_0_0$PositionManagerFunctionOutputs memory outputs) virtual external;

    function triggerOnPositionManagerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x791b98bc),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onPositionManagerFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PrePositionManagerFunction {
    function prePositionManagerFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPrePositionManagerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x791b98bc),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.prePositionManagerFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnPredictTokenFunction {
    function onPredictTokenFunction(FunctionContext memory ctx, ClankerV1_0_0$PredictTokenFunctionInputs memory inputs, ClankerV1_0_0$PredictTokenFunctionOutputs memory outputs) virtual external;

    function triggerOnPredictTokenFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x87eeffa4),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onPredictTokenFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PrePredictTokenFunction {
    function prePredictTokenFunction(PreFunctionContext memory ctx, ClankerV1_0_0$PredictTokenFunctionInputs memory inputs) virtual external;

    function triggerPrePredictTokenFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x87eeffa4),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.prePredictTokenFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnProtocolCutFunction {
    function onProtocolCutFunction(FunctionContext memory ctx, ClankerV1_0_0$ProtocolCutFunctionOutputs memory outputs) virtual external;

    function triggerOnProtocolCutFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xde04f42e),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onProtocolCutFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreProtocolCutFunction {
    function preProtocolCutFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreProtocolCutFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xde04f42e),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preProtocolCutFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnRenounceOwnershipFunction {
    function onRenounceOwnershipFunction(FunctionContext memory ctx) virtual external;

    function triggerOnRenounceOwnershipFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x715018a6),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onRenounceOwnershipFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreRenounceOwnershipFunction {
    function preRenounceOwnershipFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreRenounceOwnershipFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x715018a6),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preRenounceOwnershipFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnSetDeprecatedFunction {
    function onSetDeprecatedFunction(FunctionContext memory ctx, ClankerV1_0_0$SetDeprecatedFunctionInputs memory inputs) virtual external;

    function triggerOnSetDeprecatedFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xd848dee7),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onSetDeprecatedFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreSetDeprecatedFunction {
    function preSetDeprecatedFunction(PreFunctionContext memory ctx, ClankerV1_0_0$SetDeprecatedFunctionInputs memory inputs) virtual external;

    function triggerPreSetDeprecatedFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xd848dee7),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preSetDeprecatedFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnSwapRouterFunction {
    function onSwapRouterFunction(FunctionContext memory ctx, ClankerV1_0_0$SwapRouterFunctionOutputs memory outputs) virtual external;

    function triggerOnSwapRouterFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xc31c9c07),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onSwapRouterFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreSwapRouterFunction {
    function preSwapRouterFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreSwapRouterFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xc31c9c07),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preSwapRouterFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnTaxCollectorFunction {
    function onTaxCollectorFunction(FunctionContext memory ctx, ClankerV1_0_0$TaxCollectorFunctionOutputs memory outputs) virtual external;

    function triggerOnTaxCollectorFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xbea1dcf8),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onTaxCollectorFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreTaxCollectorFunction {
    function preTaxCollectorFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreTaxCollectorFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xbea1dcf8),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preTaxCollectorFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnTaxRateFunction {
    function onTaxRateFunction(FunctionContext memory ctx, ClankerV1_0_0$TaxRateFunctionOutputs memory outputs) virtual external;

    function triggerOnTaxRateFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x771a3a1d),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onTaxRateFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreTaxRateFunction {
    function preTaxRateFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreTaxRateFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x771a3a1d),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preTaxRateFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnToggleBundleFeeSwitchFunction {
    function onToggleBundleFeeSwitchFunction(FunctionContext memory ctx, ClankerV1_0_0$ToggleBundleFeeSwitchFunctionInputs memory inputs) virtual external;

    function triggerOnToggleBundleFeeSwitchFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xb0fad6f0),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onToggleBundleFeeSwitchFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreToggleBundleFeeSwitchFunction {
    function preToggleBundleFeeSwitchFunction(PreFunctionContext memory ctx, ClankerV1_0_0$ToggleBundleFeeSwitchFunctionInputs memory inputs) virtual external;

    function triggerPreToggleBundleFeeSwitchFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xb0fad6f0),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preToggleBundleFeeSwitchFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnTransferOwnershipFunction {
    function onTransferOwnershipFunction(FunctionContext memory ctx, ClankerV1_0_0$TransferOwnershipFunctionInputs memory inputs) virtual external;

    function triggerOnTransferOwnershipFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xf2fde38b),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onTransferOwnershipFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreTransferOwnershipFunction {
    function preTransferOwnershipFunction(PreFunctionContext memory ctx, ClankerV1_0_0$TransferOwnershipFunctionInputs memory inputs) virtual external;

    function triggerPreTransferOwnershipFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xf2fde38b),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preTransferOwnershipFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnUniswapV3FactoryFunction {
    function onUniswapV3FactoryFunction(FunctionContext memory ctx, ClankerV1_0_0$UniswapV3FactoryFunctionOutputs memory outputs) virtual external;

    function triggerOnUniswapV3FactoryFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x5b549182),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onUniswapV3FactoryFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreUniswapV3FactoryFunction {
    function preUniswapV3FactoryFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreUniswapV3FactoryFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x5b549182),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preUniswapV3FactoryFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnUpdateDefaultLockingPeriodFunction {
    function onUpdateDefaultLockingPeriodFunction(FunctionContext memory ctx, ClankerV1_0_0$UpdateDefaultLockingPeriodFunctionInputs memory inputs) virtual external;

    function triggerOnUpdateDefaultLockingPeriodFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x3aa10f1f),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onUpdateDefaultLockingPeriodFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreUpdateDefaultLockingPeriodFunction {
    function preUpdateDefaultLockingPeriodFunction(PreFunctionContext memory ctx, ClankerV1_0_0$UpdateDefaultLockingPeriodFunctionInputs memory inputs) virtual external;

    function triggerPreUpdateDefaultLockingPeriodFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x3aa10f1f),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preUpdateDefaultLockingPeriodFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnUpdateLiquidityLockerFunction {
    function onUpdateLiquidityLockerFunction(FunctionContext memory ctx, ClankerV1_0_0$UpdateLiquidityLockerFunctionInputs memory inputs) virtual external;

    function triggerOnUpdateLiquidityLockerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x9dbb8c9f),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onUpdateLiquidityLockerFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreUpdateLiquidityLockerFunction {
    function preUpdateLiquidityLockerFunction(PreFunctionContext memory ctx, ClankerV1_0_0$UpdateLiquidityLockerFunctionInputs memory inputs) virtual external;

    function triggerPreUpdateLiquidityLockerFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x9dbb8c9f),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preUpdateLiquidityLockerFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnUpdateProtocolFeesFunction {
    function onUpdateProtocolFeesFunction(FunctionContext memory ctx, ClankerV1_0_0$UpdateProtocolFeesFunctionInputs memory inputs) virtual external;

    function triggerOnUpdateProtocolFeesFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x4de2fae7),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onUpdateProtocolFeesFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreUpdateProtocolFeesFunction {
    function preUpdateProtocolFeesFunction(PreFunctionContext memory ctx, ClankerV1_0_0$UpdateProtocolFeesFunctionInputs memory inputs) virtual external;

    function triggerPreUpdateProtocolFeesFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x4de2fae7),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preUpdateProtocolFeesFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnUpdateTaxCollectorFunction {
    function onUpdateTaxCollectorFunction(FunctionContext memory ctx, ClankerV1_0_0$UpdateTaxCollectorFunctionInputs memory inputs) virtual external;

    function triggerOnUpdateTaxCollectorFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x1962d947),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onUpdateTaxCollectorFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreUpdateTaxCollectorFunction {
    function preUpdateTaxCollectorFunction(PreFunctionContext memory ctx, ClankerV1_0_0$UpdateTaxCollectorFunctionInputs memory inputs) virtual external;

    function triggerPreUpdateTaxCollectorFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x1962d947),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preUpdateTaxCollectorFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnUpdateTaxRateFunction {
    function onUpdateTaxRateFunction(FunctionContext memory ctx, ClankerV1_0_0$UpdateTaxRateFunctionInputs memory inputs) virtual external;

    function triggerOnUpdateTaxRateFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xe42efd54),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onUpdateTaxRateFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreUpdateTaxRateFunction {
    function preUpdateTaxRateFunction(PreFunctionContext memory ctx, ClankerV1_0_0$UpdateTaxRateFunctionInputs memory inputs) virtual external;

    function triggerPreUpdateTaxRateFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0xe42efd54),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preUpdateTaxRateFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$OnWethFunction {
    function onWethFunction(FunctionContext memory ctx, ClankerV1_0_0$WethFunctionOutputs memory outputs) virtual external;

    function triggerOnWethFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x3fc8cef3),
            triggerType: TriggerType.FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.onWethFunction.selector
        });
    }
}

abstract contract ClankerV1_0_0$PreWethFunction {
    function preWethFunction(PreFunctionContext memory ctx) virtual external;

    function triggerPreWethFunction() view external returns (Trigger memory) {
        return Trigger({
            abiName: "ClankerV1_0_0",
            selector: bytes4(0x3fc8cef3),
            triggerType: TriggerType.PRE_FUNCTION,
            listenerCodehash: address(this).codehash,
            handlerSelector: this.preWethFunction.selector
        });
    }
}


struct ClankerV1_0_0$EmitAllEvents$OwnershipTransferred {
  address previousOwner;
  address newOwner;
}

struct ClankerV1_0_0$EmitAllEvents$TokenCreated {
  address tokenAddress;
  uint256 lpNftId;
  address deployer;
  uint256 fid;
  string name;
  string symbol;
  uint256 supply;
  address lockerAddress;
  string castHash;
}

contract ClankerV1_0_0$EmitAllEvents is
  ClankerV1_0_0$OnOwnershipTransferredEvent,
ClankerV1_0_0$OnTokenCreatedEvent
{
  event OwnershipTransferred(ClankerV1_0_0$EmitAllEvents$OwnershipTransferred);
  event TokenCreated(ClankerV1_0_0$EmitAllEvents$TokenCreated);

  function onOwnershipTransferredEvent(EventContext memory ctx, ClankerV1_0_0$OwnershipTransferredEventParams memory inputs) virtual external override {
    emit OwnershipTransferred(ClankerV1_0_0$EmitAllEvents$OwnershipTransferred(inputs.previousOwner, inputs.newOwner));
  }
function onTokenCreatedEvent(EventContext memory ctx, ClankerV1_0_0$TokenCreatedEventParams memory inputs) virtual external override {
    emit TokenCreated(ClankerV1_0_0$EmitAllEvents$TokenCreated(inputs.tokenAddress, inputs.lpNftId, inputs.deployer, inputs.fid, inputs.name, inputs.symbol, inputs.supply, inputs.lockerAddress, inputs.castHash));
  }

  function allTriggers() view external returns (Trigger[] memory) {
    Trigger[] memory triggers = new Trigger[](2);
    triggers[0] = this.triggerOnOwnershipTransferredEvent();
    triggers[1] = this.triggerOnTokenCreatedEvent();
    return triggers;
  }
}