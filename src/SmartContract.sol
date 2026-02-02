// SPDX-Licence-Identifier: MIT

pragma solidity ^0.8.20;

contract SmartContract{
    uint256 public halfAnswerOfLife = 21;
    address public myEthereumContractAddress = address(this);
    address public myEthereumAddress = msg.sender;
    string public PoCIsWhat = "PoC is good, PoC is life.";
    bool internal _AreYouABadPerson = false;
    int256 private _youAreACheater = -42;
    address private owner;


// advenced type

    bytes32 _whoIsTheBest;
    mapping (string => uint256) public myGrades;
    string[5] public myPhoneNumber;

    // creation d un role
   enum roleEnum { STUDENT, TEACHER }

    // creation d'une struct on declare les variables et on les types
    struct informations {
        string firstName;
        string lastName;
        uint8 age;
        string city;
        roleEnum role;
         }

 // creation d une instance en utilisant les variable de la struct
 // on appel la struct et on passe des valeurs aux variables

        informations public myInformations = informations ({ 
            firstName:"lily",
            lastName:"pomme",
            age: 23,
            city:"paris",
            role : roleEnum.STUDENT

             });

constructor() {
    owner = msg.sender; // celui qui déploie = propriétaire
}

modifier onlyOwner() {
    require(msg.sender == owner, "Not the owner");
    _; // le code de la fonction protégée sera exécuté ici
}

function completeHalfAnswerOfLife() public onlyOwner {
    halfAnswerOfLife += 21;
}
        
// la fonction view est une fonction qu on ne peut que lire 

function getHalfAnswerOfLife() public view returns (uint256) {
    return halfAnswerOfLife;
}
   

function _getMyEthereumContractAddress() internal view returns (address) {
   return myEthereumContractAddress;
}

function getPoCIsWhat() external view returns (string memory) {
   return PoCIsWhat;
}

// modif d'une variable puisqu'on utilise set 
function _setAreYouABadPerson(bool _value) internal {
    _AreYouABadPerson = _value;
}


function editMyCity(string calldata _newCity) public {
    myInformations.city = _newCity;
}

function getMyFullName() public view returns (string memory) {
    return string(
        abi.encodePacked(
            myInformations.firstName,
            " ",
            myInformations.lastName
        )
    );
}

function hashMyMessage(string calldata _message) public pure returns (bytes32) {
    return keccak256(abi.encodePacked(_message));
}





} 

