// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "hardhat/console.sol";

contract Universidad258682 {

    struct Estudiante {
        uint id;
        string nombre;
        uint promedio;
        bool estado;
    }

    Estudiante[] public estudiantes;

    address public dirContrato = 0xA6D26090a198B63Dc29712370F2f66ACfffdaEF1;

    modifier registrarLog() {
        console.log("Ejecutado por: 258682 - Jimenez Atoche Sthefano");
        _;
    }

    constructor() registrarLog() {
    }

    function agregarElemento(uint _id, string memory _nombre, uint _promedio)
        public registrarLog()
    {
        for (uint i = 0; i < estudiantes.length; i++) {
            require(estudiantes[i].id != _id, "Estudiante con ese ID ya existe");
        }
        require(_promedio <= 20, "El promedio no puede ser mayor a 20");

        estudiantes.push(Estudiante(_id, _nombre, _promedio, true));
    }

    function contarElementos() public registrarLog() returns (uint) {
        return estudiantes.length;
    }

    // Punto 5-a: inactivar un elemento por su posicion en el arreglo (inicia en 0)
    function inactivarElemento(uint _posicion) public registrarLog() {
        require(_posicion < estudiantes.length, "Posicion invalida");
        estudiantes[_posicion].estado = false;
    }

    // Punto 5-b: dir termina en B [9-F] -> pintar elementos con id impar
    function pintarElementosImpares() public registrarLog() {
        for (uint i = 0; i < estudiantes.length; i++) {
            if (estudiantes[i].id % 2 != 0) {
                console.log("Estudiante ID impar:", estudiantes[i].id, estudiantes[i].nombre);
            }
        }
    }
}