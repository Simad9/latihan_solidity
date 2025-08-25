// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract MyToken is ERC20 {
    constructor() ERC20("MyToken", "MTK"){ // jadi param yang kanan itu nama token, yang kiri itu singkatannya
        _mint(msg.sender, 100 * 10 ** decimals()); // 100 dikasi 10 pangkat desimalnya
    }
}

// ### Catatan ###
// Membuat custom token, dengan ERC20, yang dimana ambil dari OpenZeppline itu.
// Karena menggunakan pareng ERC20, jadi semua function atau method yang dibutuhkan itu ada, jadi tinggal make aja

// Cara makenya
// Owner akan ngasih nominal ke akun lain, jadi di funsti transfer. Kasih alamat dari yang dituju, dan value atau total tokennya, terus harus pake akun owner yang ngasih.
// Dan nanti uang owner akan di pindahkan ke akun lain.

// Aplikasi di dunia nyata
// Jadi bisa buat sebuah komunitas atau game yang dimana mata uangnya adalah ini, jadi nanti user lain, tinggal pake uang yang dibuat oleh owner
