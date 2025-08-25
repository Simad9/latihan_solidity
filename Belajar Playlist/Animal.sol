// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract Animal {
    function sound() public pure virtual  returns (string memory){
        return "Sound";
    }
}

contract Cat is Animal{
    function sound() public pure override  returns (string memory){
        return "Meow";
    }
}

// ### Catatan ###
// Ini inheritance jadi Animal adalah parent dan Cat adalah child nya.
// Terus fungsi `virutal` itu biar nanti sama child nya fungsinya bisa diubah dan `override` itu buat override atau mengubah
// Kurang lebih begitu