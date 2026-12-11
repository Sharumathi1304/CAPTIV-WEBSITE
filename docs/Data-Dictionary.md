CAPTIV – DATA DICTIONARY

Project: Captiv Business Management System
Document: Database Data Dictionary
Version: 1.0
Purpose: To define all database tables, columns, data types, constraints and descriptions.

1. REGION TABLE

Purpose: Stores the geographical regions where Captiv operates.

Column Name	Data Type	Constraint	Description
region_id	INT	Primary Key, Auto Increment	Unique ID for each region
region_name	VARCHAR(100)	NOT NULL, UNIQUE	Name of the geographical region

Example data:

region_id	region_name
1	Asia
2	Africa
3	Middle East
4	Europe
2. COUNTRY TABLE

Purpose: Stores country information and connects each country to a region.

Column Name	Data Type	Constraint	Description
country_id	INT	Primary Key, Auto Increment	Unique country ID
country_name	VARCHAR(100)	NOT NULL	Name of the country
region_id	INT	Foreign Key, NOT NULL	References region_id in Region table

Example data:

country_id	country_name	region_id
1	India	1
2	Ghana	2
3	Oman	3
3. SECTOR TABLE

Purpose: Stores the industries or business sectors served by Captiv.

Column Name	Data Type	Constraint	Description
sector_id	INT	Primary Key, Auto Increment	Unique sector ID
sector_name	VARCHAR(100)	NOT NULL, UNIQUE	Name of the business sector

Example data:

sector_id	sector_name
1	Banking
2	Healthcare
3	Manufacturing
4	Government
4. CLIENT TABLE

Purpose: Stores information about organisations that receive services from Captiv.

Column Name	Data Type	Constraint	Description
client_id	INT	Primary Key, Auto Increment	Unique client ID
client_name	VARCHAR(150)	NOT NULL	Name of the client organisation
country_id	INT	Foreign Key, NOT NULL	References Country table
email	VARCHAR(150)	NULL Allowed	Client contact email
phone	VARCHAR(30)	NULL Allowed	Client contact number
created_at	TIMESTAMP	NULL Allowed	Date and time the client record was created

Example data:

client_id	client_name	country_id
101	ABC Bank	1
102	XYZ Healthcare	2
5. ENGINE TABLE

Purpose: Stores information about Captiv's six business engines.

Column Name	Data Type	Constraint	Description
engine_id	INT	Primary Key, Auto Increment	Unique engine ID
engine_name	VARCHAR(100)	NOT NULL, UNIQUE	Name of the business engine
description	TEXT	NULL Allowed	Description of the engine

Example data:

engine_id	engine_name
1	SkyVerse
2	ProAug
3	Optima 360
4	AION
5	SonicLynk
6	QLens
6. ENGAGEMENT TABLE

Purpose: Stores projects or service engagements associated with clients.

Column Name	Data Type	Constraint	Description
engagement_id	INT	Primary Key, Auto Increment	Unique engagement ID
client_id	INT	Foreign Key, NOT NULL	References Client table
engagement_name	VARCHAR(150)	NOT NULL	Name of the engagement
description	TEXT	NULL Allowed	Details about the engagement
start_date	DATE	NULL Allowed	Engagement start date
end_date	DATE	NULL Allowed	Engagement end date
status	VARCHAR(30)	NOT NULL	Current engagement status

Example data:

engagement_id	client_id	engagement_name	status
1	101	Banking System Upgrade	Active
2	102	Healthcare Automation	Planned
7. ENGINEER TABLE

Purpose: Stores information about engineers working on client engagements.

Column Name	Data Type	Constraint	Description
engineer_id	INT	Primary Key, Auto Increment	Unique engineer ID
engineer_name	VARCHAR(150)	NOT NULL	Engineer's full name
email	VARCHAR(150)	NOT NULL, UNIQUE	Engineer's email address
job_title	VARCHAR(100)	NULL Allowed	Engineer's job designation
is_active	BOOLEAN	NOT NULL, DEFAULT TRUE	Indicates whether the engineer is active

Example data:

engineer_id	engineer_name	job_title	is_active
1	Rahul Kumar	Java Developer	TRUE
2	Priya Sharma	Database Engineer	TRUE
8. METRIC TABLE

Purpose: Stores performance measurements associated with engagements.

Column Name	Data Type	Constraint	Description
metric_id	INT	Primary Key, Auto Increment	Unique metric ID
engagement_id	INT	Foreign Key, NOT NULL	References Engagement table
metric_name	VARCHAR(100)	NOT NULL	Name of the performance metric
metric_value	DECIMAL(12,2)	NULL Allowed	Recorded metric value
recorded_at	TIMESTAMP	NULL Allowed	Date and time the metric was recorded

Example data:

metric_id	engagement_id	metric_name	metric_value
1	1	System Availability	99.50
2	1	Response Time	2.50
9. INCIDENT TABLE

Purpose: Stores problems or incidents reported during client engagements.

Column Name	Data Type	Constraint	Description
incident_id	INT	Primary Key, Auto Increment	Unique incident ID
engagement_id	INT	Foreign Key, NOT NULL	References Engagement table
incident_title	VARCHAR(150)	NOT NULL	Short title of the incident
description	TEXT	NULL Allowed	Detailed incident description
severity	VARCHAR(20)	NULL Allowed	Severity level of the incident
status	VARCHAR(30)	NULL Allowed	Current incident status
reported_at	TIMESTAMP	NULL Allowed	Date and time the incident was reported

Example data:

incident_id	engagement_id	incident_title	severity
1	1	Login Failure	High
2	2	Report Generation Error	Medium
RELATIONSHIP TABLES

These tables connect entities that have many-to-many relationships.

10. CLIENT_SECTOR TABLE

Purpose: Connects clients with their business sectors.

Column Name	Data Type	Constraint	Description
client_id	INT	Primary Key, Foreign Key	References Client table
sector_id	INT	Primary Key, Foreign Key	References Sector table

Note: Both columns together form a Composite Primary Key.

Example data:

client_id	sector_id
101	1
101	4
102	2

This means a client can belong to multiple sectors.

11. ENGAGEMENT_ENGINE TABLE

Purpose: Connects engagements with the business engines used in those engagements.

Column Name	Data Type	Constraint	Description
engagement_id	INT	Primary Key, Foreign Key	References Engagement table
engine_id	INT	Primary Key, Foreign Key	References Engine table

Note: Both columns together form a Composite Primary Key.

Example data:

engagement_id	engine_id
1	1
1	6
2	3

This means one engagement can use multiple business engines.

12. ENGAGEMENT_ENGINEER TABLE

Purpose: Connects engineers with the engagements they work on.

Column Name	Data Type	Constraint	Description
engagement_id	INT	Primary Key, Foreign Key	References Engagement table
engineer_id	INT	Primary Key, Foreign Key	References Engineer table
assigned_at	TIMESTAMP	NULL Allowed	Date and time the engineer was assigned

Note: The combination of engagement_id and engineer_id forms a Composite Primary Key.

Example data:

engagement_id	engineer_id
1	1
1	2
2	1

This means an engineer can work on multiple engagements, and an engagement can have multiple engineers.

SUMMARY

The Captiv Business Management System contains 12 database tables.

No.	Table Name	Purpose
1	Region	Stores geographical regions
2	Country	Stores country information
3	Sector	Stores business sectors
4	Client	Stores client information
5	Engine	Stores six business engines
6	Engagement	Stores client projects
7	Engineer	Stores engineer information
8	Metric	Stores performance measurements
9	Incident	Stores reported incidents
10	Client_Sector	Connects clients and sectors
11	Engagement_Engine	Connects engagements and engines
12	Engagement_Engineer	Connects engagements and engineers
CONCLUSION

This Data Dictionary defines the structure of the proposed Captiv Business Management System database.

It identifies the tables, columns, data types, primary keys, foreign keys and constraints required to organise business information.

This document will serve as a reference during PostgreSQL database creation, backend development, data validation and future maintenance.

Document Status: Initial Database Design – Version 1.0