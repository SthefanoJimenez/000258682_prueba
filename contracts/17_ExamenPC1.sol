// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "hardhat/console.sol";

contract Universidad258682 {

    struct Estudiante {
        uint id;
        string nombre;
        uint promedio;
    }

    Estudiante[] public estudiantes;

    // Punto 3-c: atributo address con el valor del contrato desplegado (punto 2-e) .
    address public dirContrato = 0xA6D26090a198B63Dc29712370F2f66ACfffdaEF1;

    constructor() {
        console.log("Ejecutado por: 258682 - Jimenez Atoche Sthefano");
    }

    // Punto 3-a: agregar elemento
    function agregarElemento(uint _id, string memory _nombre, uint _promedio) public {
        estudiantes.push(Estudiante(_id, _nombre, _promedio));
    }

    // Punto 3-b: contar elementos
    function contarElementos() public returns (uint) {
        console.log("Ejecutado por: 258682 - Jimenez Atoche Sthefano");
        return estudiantes.length;
    }
}