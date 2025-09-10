// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {IERC1155} from "./interfaces/IERC1155.sol";
import {Events} from "./libs/events.sol";

contract ERC1155 is IERC1155 {
    string public name;
    string public symbol;
    address public owner;

    mapping(uint256 => string) private tokenUris;
    mapping(address => mapping(uint256 => uint256)) public balances;
    mapping(address => mapping(address => bool)) public approvals;

    modifier onlyOwner() {
        require(msg.sender == owner, "youre not the owner of this token");
        _;
    }

    constructor(string memory _name, string memory _symbol) {
        name = _name;
        symbol = _symbol;
        owner = msg.sender;
    }

    function mint(
        address to,
        uint256 tokenId,
        uint256 amount,
        string memory tokenUri
    ) external onlyOwner {
        require(to != address(0), "cant mint to zero address");
        require(amount > 0, "amount must be greater than zero");
        balances[to][tokenId] += amount;
    }

    function balanceOf(
        address account,
        uint256 id
    ) public view returns (uint256) {
        return balances[account][id];
    }

    function balanceOfBatch(
        address[] memory accounts,
        uint256[] memory ids
    ) public view returns (uint256[] memory) {
        uint256[] memory batchBalances = new uint256[](accounts.length);
        for (uint256 i = 0; i < accounts.length; i++) {
            batchBalances[i] = balanceOf(accounts[i], ids[i]);
        }
        return batchBalances;
    }

    function setApprovalForAll(address operator, bool approved) public {
        require(msg.sender != operator, "");
        approvals[msg.sender][operator] = approved;
    }

    function isApprovedForAll(
        address account,
        address operator
    ) public view returns (bool) {
        return approvals[account][operator];
    }

    function safeTransferFrom(
        address from,
        address to,
        uint256 id,
        uint256 amount,
        bytes memory data
    ) public {
        require(to != address(0), "Cant Transfer to zero address");
        require(balances[from][id] >= amount, "insufficient balances");

        balances[from][id] -= amount;
        balances[to][id] += amount;
    }

    function safeBatchTransferFrom(
        address from,
        address to,
        uint256[] memory ids,
        uint256[] memory amounts,
        bytes memory data
    ) public {
        require(to != address(0), "Cant Transfer to zero address");

        for (uint256 i = 0; i < ids.length; i++) {
            require(
                balances[from][ids[i]] >= amounts[i],
                "Insufficient balance"
            );
            balances[from][ids[i]] -= amounts[i];
            balances[to][ids[i]] += amounts[i];
        }
    }

    function uri(uint256 tokenId) public view returns (string memory) {
        return tokenUris[tokenId];
    }

    function safeTransferFrom(
        address _from,
        address _to,
        uint256 _value,
        bytes calldata _data
    ) external override {}

    function safeBatchTransferFrom(
        address _from,
        address _to,
        uint256[] calldata _value,
        bytes calldata _data
    ) external override {}
}
