// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "hardhat/console.sol";

contract Universidad258682 {

    struct Estudiante {
        uint id;
        string nombre;
        uint promedio;
        bool estado;          // Punto 4-a: atributo adicional booleano
    }

    Estudiante[] public estudiantes;

    address public dirContrato = 0xA6D26090a198B63Dc29712370F2f66ACfffdaEF1;

    // Punto 4-d: modifier para no repetir el mensaje
    modifier registrarLog() {
        console.log("Ejecutado por: 258682 - Jimenez Atoche Sthefano");
        _;
    }

    constructor() registrarLog() {
    }

    // Punto 3-a + 4-b + 4-c: agregar elemento con validaciones
    function agregarElemento(uint _id, string memory _nombre, uint _promedio)
        public registrarLog()
    {
        // Punto 4-b: validar que el id no se repita
        for (uint i = 0; i < estudiantes.length; i++) {
            require(estudiantes[i].id != _id, "Estudiante con ese ID ya existe");
        }
        // Punto 4-c: validacion sobre un atributo de la Parte 1 (promedio)
        require(_promedio <= 20, "El promedio no puede ser mayor a 20");

        estudiantes.push(Estudiante(_id, _nombre, _promedio, true));
    }

    // Punto 3-b: contar elementos
    function contarElementos() public registrarLog() returns (uint) {
        return estudiantes.length;
    }
}