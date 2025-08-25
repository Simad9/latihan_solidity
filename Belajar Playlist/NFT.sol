// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract NFT is ERC721 {
    uint256 public nextId; // kalo di database itu primary key cuman makin banyak komputasi makin besar gass feenya

    constructor() ERC721 ("MyToken", "NFT") {} // Yang kiri nama NFT, yang kanan logonya

    function mint() public {
        _mint(msg.sender, nextId);
        nextId++; // dibuat increment biar unik
    }
}

// ### Catatan ###
// NFT yang ditau adalah yang gambar, tapi aslinya adalah kepemilikan, dan gambar itu hanya meta data nya aja sebenarnya.

// Cara Make
// Cara makenya adalah owner membuat NFT dengan menekan tombol mint, dan owner punya barangnya. 
// Makin banyak klik mint, maka jumlah makin banyak, dan id juga incrmenet.
// Dan nanti bisa ngasih NFT itu, ke addres lain

// Rupanya kalo misal mint atau NFT nya belum terdaftar mau di transfer gak bisa. Jadi harus terdaftar dulu di jaringan blockchainnya.

// Function yang dipake : 
// mint buat menggadakan, atau yang dibut itu, jadi nextId nya berbeda beda
// SafeTransferFrom, buat ngirim NFT ke addres lain
// BalanceOf, buat ngecek punya berapa NFT
// name, melihat nama
// nextId, udah berapa
// symbol, symbol NFT nya