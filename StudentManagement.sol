// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentManagement {

    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    mapping(uint => Student) private students;
    mapping(uint => bool) private studentExists;

    function addStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {
        require(!studentExists[_id], "Student with this ID already exists.");
        students[_id] = Student(_id, _name, _age, _department);
        studentExists[_id] = true;
    }

    function updateStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {
        require(studentExists[_id], "Student does not exist. Cannot update.");
        students[_id] = Student(_id, _name, _age, _department);
    }

    function getStudent(uint _id)
        public
        view
        returns (uint id, string memory name, uint age, string memory department)
    {
        require(studentExists[_id], "Student does not exist.");
        Student memory s = students[_id];
        return (s.id, s.name, s.age, s.department);
    }
}