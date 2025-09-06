//SPDX-License-Identifier:MIT
pragma solidity >=0.8.0 <0.9.0;
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import{Base64} from "@openzeppelin/contracts/utils/Base64.sol";
contract MoodNft is ERC721 {
error MoodNft__CantFlipMoodIfNotOwner();

    uint256 private tokenCounter;
    string private s_sadSvgImageUri;
    string private s_happySvgImageUri;
    enum mood{
        HAPPY,SAD
    }
    mapping(uint256=>mood) private s_tokenIdToMood;
    constructor(string memory sadSvgImageUri, string memory happySvgImageUri) ERC721("Mood nft","Mn"){
        tokenCounter =0;
        s_sadSvgImageUri = sadSvgImageUri;
        s_happySvgImageUri = happySvgImageUri;
    }
function mintNft() public{
    _safeMint(msg.sender,tokenCounter);
    s_tokenIdToMood[tokenCounter]= mood.HAPPY;
tokenCounter++;
}
function flipMood(uint256 tokenId) public{
    //only owner should flip the mood
    address owner = ownerOf(tokenId);
    if(owner != msg.sender&&getApproved(tokenId) != msg.sender){
revert MoodNft__CantFlipMoodIfNotOwner(); 
    }
    if(s_tokenIdToMood[tokenId] == mood.HAPPY ){
        s_tokenIdToMood[tokenId] = mood.SAD;
    }
    else{
        s_tokenIdToMood[tokenId] = mood.HAPPY;
    }
}
function tokenURI (uint256 tokenId) public view override returns(string memory){
string memory imageURI ;
    if(s_tokenIdToMood[tokenId] == mood.HAPPY){
        imageURI = s_happySvgImageUri;
    }
    else{
        imageURI = s_sadSvgImageUri;
    }
    string memory ghusa =  "data:application/json;base64,";
     return string(
    abi.encodePacked(
  ghusa,
Base64.encode(
   bytes(abi.encodePacked('{"name":"', name(),'","description":"An NFt That reflects the owners mood.","attributes":[{"trait_type":"moodiness","value":100}],"image":"',imageURI,'"}')))));


}
}