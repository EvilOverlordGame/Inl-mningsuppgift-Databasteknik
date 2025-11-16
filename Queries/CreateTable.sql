DROP TABLE IF EXISTS Suppliers;

DROP TABLE IF EXISTS Address;

DROP TABLE IF EXISTS Cities;

DROP TABLE IF EXISTS PostalCodes;

DROP TABLE IF EXISTS AddressTypes;

DROP TABLE IF EXISTS ContactPersons;

DROP TABLE IF EXISTS PhoneNumbers;

DROP TABLE IF EXISTS EmailAddresses;

DROP TABLE IF EXISTS SalesOrder;

DROP TABLE IF EXISTS Products;

DROP TABLE IF EXISTS OrderItems;

DROP TABLE IF EXISTS SuppliersAddress;

DROP TABLE IF EXISTS ContactsPhoneNumbers;

DROP TABLE IF EXISTS ContactsEmail;

DROP TABLE IF EXISTS SuppliersContacts;

CREATE TABLE Suppliers (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name VARCHAR(30) NOT NULL
);

CREATE TABLE Address (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    AddressLine VARCHAR(40) NOT NULL,
    PostalCodeId INTEGER NOT NULL
);

CREATE TABLE Cities (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    City VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE PostalCodes (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    PostalCode VARCHAR(5) NOT NULL UNIQUE,
    CityId INTEGER NOT NULL,
    FOREIGN KEY (CityId) REFERENCES Cities (Id)
);

CREATE TABLE AddressTypes (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Value VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE ContactPersons (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName VARCHAR(15) NOT NULL,
    LastName VARCHAR(30) NOT NULL
);

CREATE TABLE PhoneNumbers (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    PhoneNumber VARCHAR(25) NOT NULL UNIQUE
);

CREATE TABLE EmailAddresses (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Email VARCHAR(80)
);

------------------------------------------------

CREATE TABLE SalesOrder (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    SupplierId INTEGER
);

CREATE TABLE Products (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    ItemNumber VARCHAR(20) NOT NULL UNIQUE,
    Name VARCHAR(60) NOT NULL,
    PriceByKg FLOAT NOT NULL
);

CREATE TABLE OrderItems (
    SaleId INTEGER,
    ProductId INTEGER,
    Quantity INTEGER NOT NULL,
    Price FLOAT NOT NULL,
    PRIMARY KEY (SaleId, ProductId),
    FOREIGN KEY (ProductId) REFERENCES Products (Id),
    FOREIGN KEY (SaleId) REFERENCES SalesOrders (Id)
);

------------------------------------------------

CREATE TABLE SuppliersContacts (
    SupplierId INTEGER,
    ContactId INTEGER,
    PRIMARY KEY (SupplierId, ContactId),
    FOREIGN KEY (SupplierId) REFERENCES Suppliers (Id),
    FOREIGN KEY (ContactId) REFERENCES ContactPersons (Id)
);

CREATE TABLE SuppliersAddress (
    SupplierId INTEGER,
    AddressId INTEGER,
    AddressTypeId INTEGER,
    PRIMARY KEY (
        SupplierId,
        AddressId,
        AddressTypeId
    ),
    FOREIGN KEY (SupplierId) REFERENCES Suppliers (Id),
    FOREIGN KEY (AddressId) REFERENCES Addresses (Id),
    FOREIGN KEY (AddressTypeId) REFERENCES AddressTypes (Id)
);

CREATE TABLE ContactsPhoneNumbers (
    ContactId INTEGER,
    PhoneId INTEGER,
    PRIMARY KEY (ContactId, PhoneId),
    FOREIGN KEY (ContactId) REFERENCES ContactPersons (Id),
    FOREIGN KEY (PhoneId) REFERENCES PhoneNumbers (Id)
);

CREATE TABLE ContactsEmail (
    ContactId INTEGER,
    EmailId INTEGER,
    PRIMARY KEY (ContactId, EmailId),
    FOREIGN KEY (ContactId) REFERENCES ContactPersons (Id),
    FOREIGN KEY (EmailId) REFERENCES EmailAddresses (Id)
);