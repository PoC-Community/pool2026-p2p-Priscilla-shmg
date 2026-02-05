// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/SmartContract.sol";
// Create tests for getHalfAnswerOfLife() 

contract SmartContractTest is Test { // parenthèse mère

    SmartContract tst; // on crée la variable

    function setUp() public {
        tst = new SmartContract(); // on cree un nouveau contrat
    }

    function testGetHalfAnswerOfLife() public {
        uint256 result = tst.getHalfAnswerOfLife();
        assertEq(result, 21);
    }

// on crée le helper
    function testInternalAreYouABadPerson() public {
        SmartContractHelper helper = new SmartContractHelper();
        bool value = helper.getAreYouABadPerson();
        assertEq(value, false);
    }

    function testMyInformationsStruct() public {
    (
        string memory firstName,
        string memory lastName,
        uint8 age,
        string memory city,
        SmartContract.roleEnum role
    ) = tst.myInformations(); // on appelle le struct 

    assertEq(firstName, "lily");
    assertEq(lastName, "pomme");
    assertEq(age, 23);
    assertEq(city, "paris");
    assertEq(uint(role), uint(SmartContract.roleEnum.STUDENT));
}


}

contract SmartContractHelper is SmartContract {
    function getAreYouABadPerson() public view returns (bool) {
        return _AreYouABadPerson;
    }
}
