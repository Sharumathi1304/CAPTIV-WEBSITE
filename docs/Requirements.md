CAPTIV – SYSTEM REQUIREMENTS DOCUMENT

Project Name: Captiv Business Management System
Document Name: Functional and Non-Functional Requirements
Version: 1.0
Prepared For: Day 2 Project Assignment
Status: Initial Requirements – Version 1.0

1. INTRODUCTION
1.1 Purpose

The purpose of this document is to define the functional and non-functional requirements of the Captiv Business Management System.

The proposed application will help manage Captiv's business information, including geographical regions, countries, clients, business sectors, business engines, engagements, engineers, performance metrics and incidents.

This document will serve as a reference for database design, backend development, frontend development and software testing.

1.2 Project Scope

The system is designed to organise and manage business-related information in a centralised database.

The main functionalities include:

Managing geographical regions and countries.
Managing client information.
Managing business sectors.
Maintaining Captiv's six business engines.
Creating and managing client engagements.
Assigning engineers to engagements.
Recording engagement performance metrics.
Reporting and tracking incidents.
1.3 Intended Users

The proposed system may be used by:

Administrators
Project Managers
Engineers
Business Operations Teams
2. FUNCTIONAL REQUIREMENTS

Functional requirements describe the specific operations and features that the system must provide.

Requirement ID	Requirement Description
FR-01	The system shall allow authorised users to add new client records.
FR-02	The system shall allow users to view, update and search client information.
FR-03	The system shall store and display geographical regions and countries.
FR-04	The system shall allow users to add, update and view business sector information.
FR-05	The system shall allow a client to be associated with one or more business sectors.
FR-06	The system shall store and display all six Captiv business engines: SkyVerse, ProAug, Optima 360, AION, SonicLynk and QLens.
FR-07	The system shall allow authorised users to create new engagements for registered clients.
FR-08	The system shall allow an engagement to use one or more business engines.
FR-09	The system shall allow users to register and maintain engineer information.
FR-10	The system shall allow project managers to assign engineers to engagements.
FR-11	The system shall allow users to record performance metrics for each engagement.
FR-12	The system shall allow users to report incidents associated with engagements.
FR-13	The system shall allow users to update and track incident status and severity.
FR-14	The system shall allow users to view engagement details and current status.
FR-15	The system shall allow users to filter client and engagement records by country, sector and status.
FR-16	The system shall allow authorised users to view engagement performance metrics and incident information.
3. NON-FUNCTIONAL REQUIREMENTS

Non-functional requirements describe the quality, performance, security and reliability expected from the application.

Requirement ID	Requirement Description
NFR-01	The application should load standard pages within 3 seconds under normal operating conditions.
NFR-02	The system shall restrict access to protected information to authorised users.
NFR-03	The application shall validate user input before saving information to the database.
NFR-04	The database shall maintain referential integrity between related tables.
NFR-05	The database should support regular backups to prevent data loss.
NFR-06	The application should be developed using modular and maintainable code.
NFR-07	The application should support commonly used modern web browsers.
NFR-08	The system should display clear error messages when an operation fails.
NFR-09	The system should be designed to support future growth in clients, engagements and records.
NFR-10	Sensitive information should be protected during transmission using HTTPS.
NFR-11	The system should prevent unauthorised modification or deletion of business records.
NFR-12	The database should use appropriate constraints to maintain data accuracy and consistency.
4. BUSINESS RULES

Business rules define the conditions that the application and database must follow.

Rule ID	Business Rule
BR-01	Every client must have a unique client ID.
BR-02	Every client must be associated with a valid country.
BR-03	A country must belong to a valid geographical region.
BR-04	A client may belong to multiple business sectors.
BR-05	Every engagement must belong to an existing client.
BR-06	An engagement must use at least one business engine before it is considered fully configured.
BR-07	An engineer may be assigned to multiple engagements.
BR-08	An engagement may have multiple engineers.
BR-09	Every metric must be associated with an existing engagement.
BR-10	Every incident must be associated with an existing engagement.
5. ASSUMPTIONS AND CONSTRAINTS
5.1 Assumptions
The system will use PostgreSQL as its database management system.
The application will have a web-based frontend and backend.
Users will have different responsibilities depending on their roles.
Each client will have a valid country associated with it.
Each engagement will be associated with a registered client.
The six Captiv business engines will be maintained as reference data.
5.2 Constraints
The system must use a relational database structure.
Primary keys and foreign keys must be defined appropriately.
Duplicate unique identifiers must not be allowed.
Required fields must not accept empty values.
The system must maintain relationships between database tables.
6. CONCLUSION

The Captiv Business Management System is proposed to organise business information and improve the management of clients, engagements, engineers, business engines, performance metrics and incidents.

The functional requirements define the operations that the system must perform, while the non-functional requirements define the expected quality, security, performance and reliability.

The business rules establish the conditions that must be followed when storing and managing information.

This requirements document will act as a foundation for the next stages of the Software Development Life Cycle (SDLC), including database implementation, backend development, frontend development and testing.

Document Status: Initial Requirements – Version 1.0