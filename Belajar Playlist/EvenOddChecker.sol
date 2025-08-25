// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract EvenOddChecker {
    function isEven (uint num) public pure returns (bool){
        return num % 2 == 0;
    }

    function longSum (uint n) public pure returns (uint) {
        uint sum = 0;
        for(uint i = 1; i <= n; i++){
            sum += i;
        }
        return sum;
    }
}

// ### Catatan ###
// jadi ada `public`, `private`, `internal`, dan `eksternal`. Dijelasin yang `public` dan `private`
// Kalo `public` itu berarti bisa diakses di smart contract lainnya, kalo `private` hanya di smart contract itu sendiri
// Terus ada `pure` dan `view`, kalo `view` hanya menampilkan saja kalo `pure` itu bisa masukin inputan
// function longSum ini kayak fibonaci kayaknya