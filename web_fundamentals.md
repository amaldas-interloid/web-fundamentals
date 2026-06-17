
<h1 style="color: red;">CLIENT</h1>



### <b style ="color: green;">Client</b> is a Device , Application or software program that sends requests to a <b style ="color: green;">server</b> and receives responses.

### Real Life Example:



when you visit the website:


```text
Chrome Browser (Client)
          │
          │ Request
          ▼
Website Server
          │
          │ Response
          ▼
Chrome Browser
```

#### Here, <b style ="color: green;">Chrome </b>is the client because it requests data from the server.




<h1 style="color: red;">SERVER</h1>

### A server is a computer or software that receives requests from clients, processes them, and returns the requested data or service.

### Simple Definition

> A server listens for requests from clients and sends back responses.

### Real-Time Example

When you open YouTube:

```text
Your Chrome Browser (Client)
            │
            │ Request: "Give me youtube.com"
            ▼
YouTube Server
            │
            │ Response: HTML, CSS, JavaScript, Videos
            ▼
Your Chrome Browser
            │
            ▼
Displays YouTube Website
```

### Types of Servers

* **Web Server** – serves web pages (e.g., Nginx)
* **Application Server** – runs business logic (e.g., FastAPI)
* **Database Server** – stores data (e.g., PostgreSQL)
* **Mail Server** – sends/receives emails
* **Dns server** - converts domain name into IP address

<h1 style="color: red;">HOST</h1>

> A host is a computer, server, laptop, mobile phone, or any device that has an IP address and communicates over a network.

---

## Example

When you visit a website:

```text
Your Laptop (Host)
        │
        │ Request
        ▼
Web Server (Host)
        │
        │ Response
        ▼
Your Laptop (Host)
```

Both your laptop and the web server are **hosts** because both have IP addresses and communicate on the network.

---

## Real-Life Analogy

Think of a network as a city.

* Houses = Hosts
* Address = IP Address
* Roads = Network

```text
House A (Host)
      │
      │ Road
      ▼
House B (Host)
```

To send a letter, you need an address. Similarly, to send data, a host needs an IP address.

<h1 style="color: red;">PROTOCOL</h1>

A **protocol** is a set of rules that devices follow to communicate with each other over a network.

### Simple Analogy

Imagine two people talking on a phone.

For the conversation to work, they must agree on:

* Which language to speak
* How to start the conversation
* How to end the conversation

These agreed-upon rules are like a **protocol**.

---

### Real-Time Example

When you open a website:

```text
Chrome Browser
      │
      │ HTTP Request
      ▼
Web Server
      │
      │ HTTP Response
      ▼
Chrome Browser
```

Here, **HTTP** is the protocol that defines how the browser and server exchange data.

---

### Common Network Protocols

| Protocol | Purpose                              |
| -------- | ------------------------------------ |
| HTTP     | Transfer web pages                   |
| HTTPS    | Secure web communication             |
| TCP      | Reliable data transfer               |
| IP       | Addressing and routing               |
| DNS      | Convert domain names to IP addresses |
| FTP      | Transfer files                       |
| SMTP     | Send emails                          |
| SSH      | Secure remote login                  |


<h1 style="color: red;">PORT</h1>

A **port** is a logical endpoint used by a computer to identify and communicate with a specific network service or application.

### Simple Analogy

Think of a building:

```text
Building Address = IP Address
Room Number      = Port Number
```

* The **IP address** identifies the computer.
* The **port number** identifies the specific application running on that computer.

For example:

```text
IP: 192.168.1.10
Port: 8000
```

This means "connect to the application listening on port 8000 of that computer."

---

### Real-Time Example

When you run a FastAPI app:

```bash
uvicorn main:app --port 8000
```

Your application listens on port **8000**.

```text
Chrome Browser
      │
      │ http://localhost:8000
      ▼
FastAPI Application
```

---

### Common Port Numbers

| Port | Service                                        |
| ---- | ---------------------------------------------- |
| 80   | HTTP                                           |
| 443  | HTTPS                                          |
| 22   | SSH                                            |
| 25   | SMTP (Email)                                   |
| 3306 | MySQL                                          |
| 5432 | PostgreSQL                                     |
| 8000 | FastAPI/Uvicorn (commonly used in development) |



<h1 style="color: red;">SOCKET</h1>


A **socket** is a communication endpoint identified by an IP address and a port number, used to exchange data between applications over a network.

A socket is created using:

```text
IP Address + Port Number
```

### Real-Time Example

When your browser opens a website:

```text
Chrome Browser
(IP: 192.168.1.5, Port: 50000)
           │
           │ Socket Connection
           ▼
Web Server
(IP: 142.250.190.78, Port: 443)
```

The browser and server communicate through sockets.
<h1 style="color: red;">IP ADDRESS</h1>

An **IP Address (Internet Protocol Address)** is a unique number assigned to a device on a network so it can be identified and communicate with other devices.

### Simple Analogy

Think of sending a letter:

```text
House Address  → IP Address
Letter         → Data
Postal Service → Network
```

Just as a house needs an address to receive mail, a device needs an IP address to receive data.

---

### Example

```text
192.168.1.10
```

This is an IPv4 address.

When your browser requests a website:

```text
Browser
   │
   │ Request
   ▼
Server IP Address
```

The IP address tells the network where to send the request.


# <h1 style="color: red;">IPv4 (Internet Protocol Version 4)</h1>

**IPv4** is the fourth version of the Internet Protocol. IPv4  is a 32-bit addressing system that uniquely identifies devices on a network using addresses such as `192.168.1.10`, enabling communication between devices over the internet and local networks.

### Example

```text
192.168.1.10
```

This is an IPv4 address.

---

## Structure of an IPv4 Address

An IPv4 address consists of **4 numbers** separated by dots.

```text
192 . 168 . 1 . 10
```

Each number:

```text
0 - 255
```

Examples:

```text
192.168.1.10
8.8.8.8
172.16.0.1
```



Because the internet has billions of devices, IPv4 addresses became limited, which led to the creation of IPv6.
# <h1 style="color: red;">IPv6 (Internet Protocol Version 6)</h1>

**IPv6** is the latest version of the Internet Protocol. IPv6 is a 128-bit addressing system designed to replace IPv4.

### Example IPv6 Address

```text
2001:0db8:85a3:0000:0000:8a2e:0370:7334
```

---


IPv6 uses **128 bits** instead of 32 bits.

```text
IPv4  → 32-bit
IPv6  → 128-bit
```

This allows an enormous number of unique addresses.

---

## Structure of IPv6

IPv6 contains **8 groups** separated by colons.

```text
2001:0db8:85a3:0000:0000:8a2e:0370:7334
```

Each group contains hexadecimal digits:

```text
0 1 2 3 4 5 6 7 8 9 A B C D E F
```


## IPv6 Address Shortening

IPv6 addresses can be shortened.

### Full Form

```text
2001:0db8:0000:0000:0000:0000:0000:0001
```

### Short Form

```text
2001:db8::1
```

Rules:

1. Leading zeros can be removed.
2. Consecutive groups of zeros can be replaced with `::`.


<h1 style="color: red;">IPv4 vs IPv6</h1>


| Feature          | IPv4         | IPv6            |
| ---------------- | ------------ | --------------- |
| Version          | 4            | 6               |
| Size             | 32-bit       | 128-bit         |
| Example          | 192.168.1.10 | 2001:db8::1     |
| Separator        | `.`          | `:`             |
| Address Capacity | ~4.3 Billion | Extremely Large |
| Current Usage    | Most common  | Growing rapidly |

---
<h1 style="color: red;">MAC Address (Media Access Control Address)</h1>


A **MAC Address**  is a unique hardware identifier assigned to a network interface card (NIC), used to identify devices and deliver data within a local network.A MAC address tells the network **which exact device** should receive the data.




---

## Real-Life Analogy

Think of:

```text
House Address  → IP Address
Person's ID    → MAC Address
```

* IP Address can change.
* MAC Address is usually fixed for the network card.


```text
00:1A:2B:3C:4D:5E
```

or

```text
00-1A-2B-3C-4D-5E
```

It consists of **12 hexadecimal characters**.



# <h1 style="color: red;">HTTP(HyperText Transfer protocol)</h1>

It is the standard set of rules that web browsers and web servers use to communicate over the internet.Common HTTP Methods

## common method in HTTP

GET – Retrieve data .

POST – Create New  data  .

PUT – Update existing data.

DELETE – Remove data. 

PATCH - Particially update the Existing data

# <h1 style="color: red;">TCP (Transmission Control Protocol)</h1>


It is one of the main protocols of the Internet that ensures **reliable communication between devices**.

---

## TCP 3-Way Handshake

```text
Client                                  Server
  |                                      |
  | ----------- SYN -------->            |   ① Step 1
  |                                      |   "Can I connect?"
  | <------ SYN + ACK ------             |   ② Step 2
  |                                      |   "Yes, I agree"
  | ----------- ACK -------->            |   ③ Step 3
  |                                      |
  | ======= Connection Established ===== |
  ```

# <h1 style="color: red;">TLS (Transport Layer Security)</h1>

Transport Layer Security (TLS) is a security protocol used to encrypt communication between a client  and a server .

```text
Client (Browser)                          Server
     |                                      |
     | ----------- Client Hello --------->  |
     |   (supported ciphers, TLS version)   |
     |                                      |
     | <---------- Server Hello ----------  |
     |   ( + certificate)                   |
     |                                      |
     | ---- Certificate Verification -----> |
     |   (checks CA trust)                  |
     |                                      |
     | <------  Key Exchange ------- >      |     
     |                                      | 
     |                                      |
     |                                      |
     | -------- Finished  ----------->      |
     | <------------ Finished  -------->    |
     |                                      |
     | ===== Secure TLS Connection ======== | 
```
# <h1 style="color: red;">Load Balancer </h1> 

A Load Balancer is a system that distributes incoming traffic across multiple servers so that no single server gets overloaded.


## METHODS IN LOAD BALANCER

### Round Robin

Sends requests one by one to each server

Server 1 → Server 2 → Server 3 → repeat

### Least Connections

Sends traffic to server with fewest active users

### IP Hash

Uses client IP to decide server

### Weighted Load Balancing

Some servers get more traffic based on capacity


<h1 style="color: red;" align="center">CLIENT-SERVER COMMUNICATION</h1>

```text

┌─────────────────────────┐
│ Client (Chrome Browser) │
└────────────┬────────────┘
             │
             │ 1. User enters:
             │    https://google.com
             ▼
┌─────────────────────────┐
│ DNS Server              │
└────────────┬────────────┘
             │
             │ 2. Resolve domain name
             │    google.com
             │          ↓
             │    142.250.183.206
             ▼
┌─────────────────────────┐
│ Client (Browser)        │
└────────────┬────────────┘
             │
             │ 3. TCP Handshake
             │    (Connection Setup)
             ▼
┌─────────────────────────┐
│ Web Server              │
└────────────┬────────────┘
             │
             │ 4. TLS Handshake
             │    (Secure Connection)
             ▼
┌─────────────────────────┐
│ Secure Connection Ready │
└────────────┬────────────┘
             │
             │ 5. HTTPS Request
             │    GET /
             ▼
┌─────────────────────────┐
│ Server                  │
│ (FastAPI / Backend)     │
└────────────┬────────────┘
             │
             │ 6. Process Request
             │
             │ 7. Query Database
             ▼
┌─────────────────────────┐
│ Database Server         │
│ (PostgreSQL)            │
└────────────┬────────────┘
             │
             │ 8. Return Data
             ▼
┌─────────────────────────┐
│ Backend Server          │
└────────────┬────────────┘
             │
             │ 9. HTTPS Response
             │    HTML / JSON
             ▼
┌─────────────────────────┐
│ Client (Browser)        │
└────────────┬────────────┘
             │
             │ 10. Render Page
             ▼
┌─────────────────────────┐
│ User Sees Website       │
└─────────────────────────┘
```
<h1 align="center" style="color:red;">WEB REQUEST LIFECYCLE</h1>
<p align="center">
  <img src="./images/image(2).png" alt="Logo">
</p>



















