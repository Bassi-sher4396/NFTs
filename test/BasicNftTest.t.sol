//SPDX-License-Identifier:MIT
pragma solidity >= 0.8.0 <0.9.0;
import {Test} from "forge-std/Test.sol";
import {DeployBasicNft} from "../script/DeployBasicNft.s.sol";
import {BasicNft} from "../src/BasicNft.sol";
contract BasicNftTest is Test{
DeployBasicNft public deployer;
BasicNft public basicNft;
address user  = makeAddr("user");
string constant public PUG = "https://ipfs.io/ipfs/QmSsYRx3LpDAb1GZQm7zZ1AuHZjfbPkD6J7s9r41xu1mf8";
    function setUp() public {
deployer = new DeployBasicNft();
basicNft = deployer.run();
    }
    function testNameIsCorrect() public view{
        string memory expectedName = "doggie";
        string memory actualName = basicNft.name();
        //  assertEq(expectedName , actualName);

        //cant compare strings with == cuz they are arrays of bytes 

      //hashing the strings
     assert( keccak256((abi.encodePacked(expectedName))) == keccak256((abi.encodePacked(actualName))));  // abi encodepacked converts string to bytes and eccak256 convrerts it to the bytes32 
    }
    function testCanMintAndHaveABalance() public{
vm.prank(user);
basicNft.mintNfts(PUG);
assert(basicNft.balanceOf(user) == 1);
assert(keccak256(abi.encodePacked(PUG)) == keccak256(abi.encodePacked(basicNft.tokenURI(0))));
    }
}