// SPDX-License-Identifier: MIT

pragma solidity 0.8.30;

contract ABIEncoderDemo {

    // Events to show the codification

    /**
     * @dev This functions encodes the pool parameters.
     * @param _tokenA First token of the pool.
     * @param _tokenB Second token of the pool.
     * @param _fee Fee of the pool.
     * @return _poolId Unique pool identifier.
     */
    function createPoolIdentifier(address _tokenA, address _tokenB, uint24 _fee) external pure returns (bytes32 _poolId) {
        // Sort tokens.
        (address _token0, address _token1) =_tokenA < _tokenB ? (_tokenA, _tokenB) : (_tokenB, _tokenA); 

        // Create a unique identifier generating hash of encodePacked of pool parameters.
        _poolId = keccak256(abi.encodePacked(_token0, _token1, _fee));
    }

    /**
     * @dev This functions generate an identifier and encode data of a trading position.
     * @param _user The owner of the trading position.
     * @param _tokenIn Input token.
     * @param _tokenOut Output token.
     * @param _amountIn Amount of the input token.
     * @param _minAmountOut Minimum amount of the output token.
     * @return _positionId Unique identifier of the trading position.
     * @return _encodedData Encoded data of the position.
     */
    function encodeTradingPosition(address _user, address _tokenIn, address _tokenOut, uint256 _amountIn, uint256 _minAmountOut) external pure returns (bytes32 _positionId, bytes memory _encodedData) {
        // Encode position data.
        _encodedData = abi.encodePacked(_user, _tokenIn, _tokenOut, _amountIn, _minAmountOut);

        // Create a unique identifier using position encodedData.
        _positionId = keccak256(_encodedData);
    }

    /**
     * @dev This functions encode data of swap parameters.
     * @param _path Array that contains the tokens addresses needed to perform the swap.
     * @param _amounts Array of the amounts of tokens used in _path.
     * @param _deadline Transaction deadline to perform the swap.
     * @return _swapData Encoded data of swap parameters.
     */
    function encodeSwapData(address[] calldata _path, uint256[] calldata _amounts, uint256 _deadline) external pure returns (bytes memory _swapData) {
        require(_path.length == _amounts.length, "Arrays length mismatch");
        _swapData = abi.encodePacked(_path, _amounts, _deadline);
    }

    /**
     * 
     * @param _maker Maker's address of the limit order.
     * @param _taker Taker's address of the limit order.
     * @param _tokenIn Input token.
     * @param _tokenOut Output token.
     * @param _amountIn Amount of the input token.
     * @param _amountOut Amount of the output token.
     * @param _nonce Unique nonce.
     * @return _orderHash Hash identifier of the limit order.
     * @return _orderData Encoded data of the limit order.
     */
    function encodeLimitOrder(address _maker, address _taker, address _tokenIn, address _tokenOut, uint256 _amountIn, uint256 _amountOut, uint256 _nonce) external pure returns (bytes32 _orderHash, bytes memory _orderData) {
        // Encode order data.
        _orderData = abi.encodePacked(_maker, _taker, _tokenIn, _tokenOut, _amountIn, _amountOut, _nonce, "LIMIT_ORDER_V1");

        // Create a unique identifier using encodedData of limit order parameters.
        _orderHash = keccak256(_orderData);
    }


    function encodeYieldPosition(address _user, bytes32 _poolId, uint256 _amount, uint256 _startTime) external pure returns (bytes32 _positionId) {
        _positionId = keccak256(abi.encodePacked(_user, _poolId, _amount, _startTime, "YIELD_POSITION"));
    }

    function encodeFlashLoanData(address _token, uint256 _amount, bytes calldata _callbackData) external pure returns (bytes memory _flashData) {
        _flashData = abi.encodePacked(_token, _amount, _callbackData, "FLASH_LOAN_V1");
    }

    function encodeStakingPoolConfig(address _token, uint256 _rewardRate, uint256 _lockPeriod, uint256 _maxStakers) external view returns (bytes memory _poolConfig) {
        _poolConfig = abi.encodePacked(_token, _rewardRate, _lockPeriod, _maxStakers, block.timestamp);
    }

    function createUserMultiPoolHash(address _user, bytes32[] calldata _poolIds) external pure returns (bytes32 _multiPoolHash) {
        _multiPoolHash = keccak256(abi.encodePacked(_user, _poolIds, "MULTI_POOL_USER"));
    }

    function encodeYieldStrategy(string calldata _strategyName, address[] calldata _pools, uint256[] calldata _weights) external pure returns (bytes memory _strategyData) {
        require(_pools.length == _weights.length, "Arrays length mismatch");

        _strategyData = abi.encodePacked(_strategyName, _pools, _weights, "YIELD_STRATEGY_V1");
    }

    function encodeCrossChainBridgeData(uint256 _sourceChain, uint256 _targetChain, address _token, uint256 _amount, address _recipient) external pure returns (bytes memory _bridgeData) {
        _bridgeData = abi.encodePacked(_sourceChain, _targetChain, _token, _amount, _recipient, "CROSS_CHAIN_BRIDGE");
    }

    function createDefiTransactionId(string calldata _txType, address _user, uint256 _timestamp, uint256 _nonce) external pure returns (bytes32 _txId) {
        _txId = keccak256(abi.encodePacked(_txType, _user, _timestamp, _nonce, "DEFI_TX"));
    }

    function encodeStopLossOrder(address _user, address _token, uint256 _amount, uint256 _stopPrice, uint256 _triggerPrice) external pure returns (bytes memory _stopLossData) {
        _stopLossData = abi.encodePacked(_user, _token, _amount, _stopPrice, _triggerPrice, "STOP_LOSS_ORDER");
    }

    function encodeTakeProfitOrder(address _user, address _token, uint256 _amount, uint256 _takeProfitprice) external pure returns (bytes memory _takeProfitData) {
        _takeProfitData = abi.encodePacked(_user, _token, _amount, _takeProfitprice, "TAKE_PROFIT_ORDER");
    }

    function encodeTrailingStopOrder(address _user, address _token, uint256 _amount, uint256 _trailingPercent, uint256 _activationPrice) external pure returns (bytes memory _trailingStopData) {
        _trailingStopData = abi.encodePacked(_user, _token, _amount, _trailingPercent, _activationPrice, "TRAILING_STOP_ORDER");
    }
}