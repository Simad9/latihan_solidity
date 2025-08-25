// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract SimpleWallet {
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
// Membuat sebuah projek dompet digital gitu.
// Jadi hanya yagn deploy saja yang bisa berinteraksi atau menggunakan function nya
// Dan jika ganti akun, gak bisa akses karena khusus yang deploy saja yang bisa
// deposit bisa di lakukan jika ditambahkan dulu di valuenya, dan satuannya itu bisa di cek sendiri di google. Kilo, Mega, dst.
// getBalance lihat isi dompet.
// withdraw itu ngambil uang intinya.

// Kasus
// Jadi di value dikasih 1Kwei, tapi karena di Remix hanya bisa Wei saja jadi 1000 untuk valuenya.
// Terus lakukan deposit, dan getBalance untuk melihat uang yang masuk.
// Terus withdraw sesuai amout yang dimiliki, nanti berkurang.
// Cek lagi dengan getBalance maka uang di dompeKecil / simple wallet ini berkurang.