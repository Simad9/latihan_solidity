// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract SimpleWalletOpenZeppline is ReentrancyGuard {
    address public owner;

    constructor(){
        owner = msg.sender;
    }

    function deposit() public payable{} // untuk melakukan pembayaran

    function getBalance() public view returns(uint){ //untuk melihat balance atau uang
        return address(this).balance;
    }

    function withdraw(uint amout) public {  // untuk melakukan transaksi ke address lain
        require(msg.sender == owner, "Only owner can call this");
        payable(msg.sender).transfer(amout);
    }
}

// ### Catatan ###
// Ini menambahkan package simplenya, jadi nambahkan dari standar komunitasnya.
// Bisa buka di OpenZeppline bagian, aku nyari di searchnya ReentrancyGuard.
// Terus nanti tinggal import aja, dan pake parentnya, kayak pelajaran inherintance sebelumnya.