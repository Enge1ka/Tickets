-- Define ENUM types for roles, ticket properties, and notification types
CREATE TYPE user_role AS ENUM ('Admin', 'Technician', 'Employee');
CREATE TYPE ticket_category AS ENUM ('Hardware', 'Software', 'Network');
CREATE TYPE ticket_priority AS ENUM ('Low', 'Medium', 'High', 'Urgent');
CREATE TYPE ticket_status AS ENUM ('Open', 'In Progress', 'On Hold', 'Resolved', 'Closed');
CREATE TYPE notification_type AS ENUM ('Assigned', 'Updated', 'Escalated');

-- Create the Users table
CREATE TABLE Users (
    UserID SERIAL PRIMARY KEY,
    Username VARCHAR(255) UNIQUE NOT NULL,
    PasswordHash VARCHAR(255) NOT NULL,
    Role user_role NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    CreatedAt TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create the Tickets table
CREATE TABLE Tickets (
    TicketID SERIAL PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Description TEXT NOT NULL,
    Department VARCHAR(255),
    Category ticket_category NOT NULL,
    Priority ticket_priority NOT NULL,
    Status ticket_status NOT NULL DEFAULT 'Open',
    AssignedTo INTEGER REFERENCES Users(UserID),
    CreatedBy INTEGER REFERENCES Users(UserID) NOT NULL,
    CreatedAt TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ResolutionNotes TEXT
);

-- Create the Ticket_History table
CREATE TABLE Ticket_History (
    HistoryID SERIAL PRIMARY KEY,
    TicketID INTEGER REFERENCES Tickets(TicketID) NOT NULL,
    UpdatedBy INTEGER REFERENCES Users(UserID) NOT NULL,
    UpdateType VARCHAR(255) NOT NULL,
    UpdateNotes TEXT,
    Timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create the Attachments table
CREATE TABLE Attachments (
    AttachmentID SERIAL PRIMARY KEY,
    TicketID INTEGER REFERENCES Tickets(TicketID) NOT NULL,
    FilePath VARCHAR(255) NOT NULL,
    UploadedBy INTEGER REFERENCES Users(UserID) NOT NULL,
    UploadedAt TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create the Notifications table
CREATE TABLE Notifications (
    NotificationID SERIAL PRIMARY KEY,
    UserID INTEGER REFERENCES Users(UserID) NOT NULL,
    TicketID INTEGER REFERENCES Tickets(TicketID) NOT NULL,
    Type notification_type NOT NULL,
    Message TEXT NOT NULL,
    IsRead BOOLEAN NOT NULL DEFAULT FALSE,
    CreatedAt TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
