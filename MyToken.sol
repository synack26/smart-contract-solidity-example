// SPDX-License-Identifier: MIT
// Menentukan lisensi kode, ini adalah praktik terbaik.
pragma solidity ^0.8.20;

/**
 * @title MyToken
 * @dev Kontrak ini mengimplementasikan token digital sederhana.
 */
contract MyToken {
    // Variabel publik untuk menyimpan nama dan simbol token.
    string public name = "My Simple Token";
    string public symbol = "MST";
    uint256 public totalSupply = 1000000;

    // Mapping untuk menyimpan saldo setiap alamat.
    // Seperti buku kas: alamat => jumlah saldo.
    mapping(address => uint256) public balanceOf;

    // Event untuk mencatat log transfer di blockchain.
    event Transfer(address indexed from, address indexed to, uint256 value);

    // Constructor: Fungsi ini hanya berjalan SEKALI saat kontrak di-deploy.
    // Memberikan semua token awal kepada alamat yang men-deploy kontrak.
    constructor() {
        balanceOf[msg.sender] = totalSupply;
    }

    /**
     * @dev Fungsi untuk mentransfer token ke alamat lain.
     * @param _to Alamat penerima.
     * @param _value Jumlah token yang akan dikirim.
     */
    function transfer(address _to, uint256 _value) public returns (bool success) {
        // Memastikan pengirim memiliki saldo yang cukup.
        require(balanceOf[msg.sender] >= _value, "Error: Saldo tidak mencukupi");

        // Mengurangi saldo pengirim.
        balanceOf[msg.sender] -= _value;
        // Menambah saldo penerima.
        balanceOf[_to] += _value;

        // Memicu event Transfer untuk mencatat transaksi.
        emit Transfer(msg.sender, _to, _value);

        return true;
    }
}