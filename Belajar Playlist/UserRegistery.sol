// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract UserRegistry {
    struct User{
        string name;
        uint age;
    }

    mapping(address => User) public users;

    function register(string memory _name, uint _age) public {
        users[msg.sender] = User(_name, _age);
    }

    function getUser() public view returns (string memory, uint){
        User memory user = users[msg.sender];
        return  (user.name, user.age);
    }
}

// ### Catatan ###
// Mapping ini berarti kayak array harusnya, dimana addres dimasukin ke User, dimana nama map atau array nya itu users.
// Terus memory itu disimpan di RAM, jadi sementara.
// Jadi bisa dibaca fungsi register mengambil nama dan age yang dituliskan, terus nanti di simpan di dalam array dengan bluprint User
// Fungsi getUser untuk menampilkan ketika selesai register. Jadi datanya disimpan di RAM, agar bisa di tampilkan
