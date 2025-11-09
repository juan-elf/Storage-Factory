// SPDX-License-Identifier: MIT
pragma solidity 0.8.19; // Start version

contract SimpleStorage{
    uint256 favoriteNumber;
    
    //uint256[] listoffavoritenumbers;//if no value favotite number will be valued by 0
    struct Person{
        uint256 favoriteNumber;
        string name;
    }
    Person[] public listofpoeple;

    mapping (string => uint256) public nametofavoritenumber;

    //Person public juan = Person({favoriteNumber: 27, name: "juan"});
    
    
    function store(uint256 _favoriteNumber) public virtual {
        favoriteNumber = _favoriteNumber;

    }
    //view, pure
    function retrieve() public view returns(uint256) {
        return favoriteNumber;
    }
    //calldata, memory, storage
    function addperson(string memory _name, uint256 _favoriteNumber) public {
        listofpoeple.push( Person(_favoriteNumber, _name));
        nametofavoritenumber[_name] = _favoriteNumber;
    }
    

}

