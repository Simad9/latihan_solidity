// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract AccessControl {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner(){ //mirip middleware kalo di backend
        require(msg.sender == owner, "Access Denied"); //logika dari middlewarenya / modifiernya
        _; //ini kayak kalo lolos lanjutin
    }

    function doAdminTask() public onlyOwner {
        //Melakukan sesuatu
    }
}

// ### Catatam ###
// Jadi belajar menggunakan modifier ini seperti middleware kayak di BE, jadi buat handle.
// Kalo disini kasusnya yang deploy aja yang bisa akses function contract ini.
// constructor sama kayak OOP pada umumnya.