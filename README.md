# 🎟️ TICKETSAFE — FAKE TICKET PREVENTION

## 📘 Project Description
**TICKETSAFE** is a blockchain-based system designed to combat counterfeit tickets by issuing and verifying event tickets on the Ethereum blockchain. Each ticket is unique, verifiable, and traceable to its legitimate owner, ensuring that fake or duplicated tickets cannot exist.

---

## 🌍 Project Vision
To create a **secure, transparent, and trustless** event ticketing system that eliminates fraud, prevents scalping, and ensures every attendee holds an authentic ticket.

---

## ⚙️ Key Features

- **Blockchain-Verified Ownership**  
  Every ticket is tied to a unique Ethereum address.

- **Immutable Ticket Records**  
  All transactions (issue, transfer, invalidate) are permanently stored on-chain.

- **Fake Ticket Prevention**  
  Only the event organizer can issue and validate tickets, eliminating duplication.

- **Ticket Transfer**  
  Allows legitimate reselling and transfer between users with full traceability.

---

## 🔧 Core Smart Contract Functions

1. `issueTicket(string _eventName, uint256 _eventDate)`  
   → Allows the event organizer to issue new tickets.

2. `transferTicket(uint256 _ticketId, address _newOwner)`  
   → Enables the ticket owner to transfer ownership.

3. `invalidateTicket(uint256 _ticketId)`  
   → Used by the organizer to mark tickets as fake or void.

4. `verifyTicket(uint256 _ticketId)`  
   → Verifies authenticity of a ticket.

---

## 🚀 Future Scope

- Integration with **QR code scanners** for easy on-site verification.  
- Development of a **web3 ticket marketplace** for secondary resales.  
- Use of **NFT standards (ERC-721)** for interoperability with other blockchain platforms.  
- Smart contract extensions for **refunds** and **multi-event support**.  
- Mobile dApp for seamless event access and verification.

---

## 📄 License
MIT License © 2025 TICKETSAFE Team
**<img width="1420" height="743" alt="{40D46A58-3F72-4CD9-BD18-11DD2F1FCB7C}" src="https://github.com/user-attachments/assets/e7766e72-d891-4d0d-92f1-6f560f94a182" />
**
