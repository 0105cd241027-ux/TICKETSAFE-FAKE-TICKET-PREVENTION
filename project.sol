// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title TICKETSAFE - Fake Ticket Prevention
 * @dev A blockchain-based ticket verification and issuance system.
 * Each ticket is unique, verifiable, and owned by a specific address.
 */

contract TicketSafe {
    address public owner;
    uint256 public ticketCounter = 0;

    struct Ticket {
        uint256 id;
        address owner;
        string eventName;
        uint256 eventDate;
        bool isValid;
    }

    mapping(uint256 => Ticket) public tickets;
    mapping(address => uint256[]) public ownerTickets;

    event TicketIssued(uint256 indexed id, address indexed owner, string eventName);
    event TicketTransferred(uint256 indexed id, address indexed from, address indexed to);
    event TicketInvalidated(uint256 indexed id);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only contract owner can perform this action");
        _;
    }

    modifier onlyTicketOwner(uint256 _ticketId) {
        require(tickets[_ticketId].owner == msg.sender, "You are not the ticket owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    /**
     * @notice Issue a new ticket for an event.
     * @param _eventName The name of the event.
     * @param _eventDate The date of the event (UNIX timestamp).
     */
    function issueTicket(string memory _eventName, uint256 _eventDate) external onlyOwner {
        ticketCounter++;
        tickets[ticketCounter] = Ticket(ticketCounter, msg.sender, _eventName, _eventDate, true);
        ownerTickets[msg.sender].push(ticketCounter);
        emit TicketIssued(ticketCounter, msg.sender, _eventName);
    }

    /**
     * @notice Transfer a ticket to another address.
     * @param _ticketId The ID of the ticket to transfer.
     * @param _newOwner The new owner of the ticket.
     */
    function transferTicket(uint256 _ticketId, address _newOwner) external onlyTicketOwner(_ticketId) {
        require(tickets[_ticketId].isValid, "Invalid ticket");
        tickets[_ticketId].owner = _newOwner;
        ownerTickets[_newOwner].push(_ticketId);
        emit TicketTransferred(_ticketId, msg.sender, _newOwner);
    }

    /**
     * @notice Invalidate a fake or misused ticket.
     * @param _ticketId The ID of the ticket to invalidate.
     */
    function invalidateTicket(uint256 _ticketId) external onlyOwner {
        require(tickets[_ticketId].isValid, "Ticket already invalidated");
        tickets[_ticketId].isValid = false;
        emit TicketInvalidated(_ticketId);
    }

    /**
     * @notice Verify if a ticket is authentic.
     * @param _ticketId The ID of the ticket.
     * @return True if valid, false otherwise.
     */
    function verifyTicket(uint256 _ticketId) external view returns (bool) {
        return tickets[_ticketId].isValid;
    }
}
