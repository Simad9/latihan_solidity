// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract EventLongger{
    event NewMessage(address sender, string message);

    function sendMessage(string memory _msg) public {
        emit NewMessage(msg.sender, _msg);
    }
}

// ### Catatan ### 
// Jadi event itu buat fungsinya buat mengetahui siapa yang sedang bertransaksi menggunakan smart contract kita.
// Simplenya buat debuging nantinya.
// Terus untuk menggunakan event, itu pasangannya emit, untuk manggil eventnya
// Bisa di cek di log nya, dan nanti juga tercatat di history gitu pokoknya hasilnya seperti ini kalo log
// `[
// 	{
// 		"from": "0x9d83e140330758a8fFD07F8Bd73e86ebcA8a5692",
// 		"topic": "0x8da45d748eefefd09cc1491cd32086b6d6a0bd7063d08f05c94df9eb1404bd80",
// 		"event": "NewMessage",
// 		"args": {
// 			"0": "0x5B38Da6a701c568545dCfcB03FcB875f56beddC4",
// 			"1": "test"
// 		}
// 	}
// ]`
// ada raq logs nya juga, yang lebih detail untuk log nya