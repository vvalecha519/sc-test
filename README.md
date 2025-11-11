# Ether.fi live coding exercise

## running tests

    // running all tests
    forge test -v

    // running a specific test
    forge test -v --mt {testName}

## contracts

    // a simple erc721 token
    ./src/Token.sol 

    // test file
    ./test/Token.t.sol

    // A contract wallet created by an unknown user
    // You are not allowed to edit this file
    ./src/TokenWallet.sol

### Task 1:

    Fix the `test_mint()` test

### Task 2:

    Fix the `test_claimFunds()` test

### Task 3:

    Investigate and implement a fix for the `test_mintMultipleTokens()` test

### Task 4:

    * Convert the contract to an upgradeable proxy of your choice.
    * Create a new copy of that contract called TokenV2 in a separate file.
    * In TokenV2 add a `whitelist` mapping that only allows certain addresses to mint
    * Add a test or script that deploys the original Token contract and then upgrades it to V2 implementation

