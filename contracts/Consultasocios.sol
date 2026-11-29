// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

interface IClubSocios {
    function esUnSocio(address cuenta) external view returns (bool);

    function donadores(address cuenta) external view returns (uint256);
}

contract ConsultaSocios {
    address public addressClub;

    constructor(address _addressClub) {
        addressClub = _addressClub;
    }

    function consultarSocio(address _cuenta) public view returns (bool) {
        IClubSocios club = IClubSocios(addressClub);
        return club.esUnSocio(_cuenta);
    }

    function consultarDonacion(address _cuenta) public view returns (uint256) {
        IClubSocios club = IClubSocios(addressClub);
        return club.donadores(_cuenta);
    }
}