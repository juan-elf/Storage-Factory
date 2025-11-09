// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;

//import "./SimpleStorage.sol";
import {SimpleStorage} from "./SimpleStorage.sol"; 
//{SimpleStorage, SimpleStorage2} to import specific part of SimpleStorage.sol
contract StorageFactory{
    SimpleStorage[] public listofSimpleStorageContracts;

    function createSimpleStoragecontract() public {
        SimpleStorage newSimpeStorageContracts = new SimpleStorage();
        listofSimpleStorageContracts.push(newSimpeStorageContracts);
    }
    function sfStore(uint256 _simpleStorageIndex, uint256 _simpleStorageNumber) public {
        listofSimpleStorageContracts[_simpleStorageIndex].store( _simpleStorageNumber);
    }

    function sfGet(uint256 _simpleStorageIndex) public view returns (uint256) {
        return listofSimpleStorageContracts[_simpleStorageIndex].retrieve();
    }

}