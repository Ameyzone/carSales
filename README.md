# Car Sales System

## Overview
SCHEMA
<img width="975" height="789" alt="image" src="https://github.com/user-attachments/assets/b422fad0-7ec8-437e-aafc-23614d61ada1" />

## Features
- Vehicle Management: Track details like name, model, type (automatic/manual), and price.
- Sales Process: Manage vehicle bookings, sales, and invoices.
- Test Drive Booking: Schedule and track test drives.
- Complaint Handling: Log and resolve customer complaints.
- Reports & Dashboards: Monitor closed deals, expected revenue, vehicle availability, and conversion rates.

## Schema Overview
Objects included:
- Vehicle
- Customer
- Model
- Invoices
- Complaints
- Vehicle Sales
- Vehicle Booking
- Test Drive

### Relationships
- Vehicle ↔ Vehicle Booking
- Vehicle ↔ Vehicle Sales
- Vehicle ↔ Case
- Vehicle Booking ↔ Vehicle Sales
- Vehicle Sales ↔ Invoice

## Validation Rules
- Prevent resale of vehicles.
- Require documents for high-value deals.
- Mandatory Sales Manager approval for ready-to-sale vehicles.
- Sales Agents cannot apply discounts exceeding 10%.
- Restrict feature changes when vehicle availability is zero.

## Flows
- Payment Portal
- Vehicle Booking
- Test Drive Scheduling
- Complaint Management

## Reports & Dashboards
- Closed deals and expected revenue by stage.
- Vehicle availability and booking status.
- Lead conversion and conversion rate.
- Test drive reports.

## Tech Stack
- Platform: Salesforce
- Objects & Relationships: Custom schema for car sales operations.
- Automation: Flows and validation rules.
- Analytics: Reports and dashboards.

## Prerequisites
- Salesforce Developer Account
- Basic knowledge of Salesforce objects and flows

## Installation Steps
1. Clone the repository:
   ```bash
   git clone <repository-url>
   ```
2. Import the Salesforce components into your org.
3. Configure user roles and permissions.
4. Deploy flows and validation rules.
