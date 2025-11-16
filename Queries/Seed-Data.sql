INSERT INTO
    Suppliers (Name)
VALUES ('ICA'),
    ('City Gross'),
    ('Coop');

INSERT INTO
    Address (AddressLine, PostalCodeId)
VALUES ('Storgatan 3', 1),
    ('Äpplevägen 6', 2),
    ('Lejongatan 2', 3);

INSERT INTO
    Cities (City)
VALUES ('Malmö'),
    ('Helsingborg'),
    ('Landskrona');

INSERT INTO
    PostalCodes (PostalCode, CityId)
VALUES ('13579', 1),
    ('12345', 2),
    ('97531', 3);

INSERT INTO
    AddressTypes (Value)
VALUES ('Leverans'),
    ('Faktura');

INSERT INTO
    ContactPersons (FirstName, LastName)
VALUES ('Bob', 'Bobsson'),
    ('Lars', 'Larsson'),
    ('Alex', 'Bengtssons');

INSERT INTO
    PhoneNumbers (PhoneNumber)
VALUES ('073-0234532'),
    ('072-3264030'),
    ('073-5443214');

INSERT INTO
    EmailAddresses (Email)
VALUES ('icaBob@gmail.com'),
    ('larsCityGross@gmail.com'),
    ('coopAlex@gmail.com');

------------------------------------------------

INSERT INTO SalesOrder (SupplierId) VALUES (1), (2), (3), (1);

INSERT INTO
    Products (ItemNumber, Name, PriceByKg)
VALUES ('MA-43211', 'Pumpabröd', 30),
    (
        'MA-444221',
        'Surdegsbröd',
        40
    ),
    (
        'MA-557654',
        'Fransk Baguette',
        50
    ),
    ('MA-987654', 'Ostbullar', 25),
    (
        'MA-111133',
        'Safransbullar',
        60
    );

INSERT INTO
    OrderItems (
        SaleId,
        ProductId,
        Quantity,
        Price
    )
VALUES (1, 5, 5, 360),
    (1, 3, 10, 500),
    (2, 4, 20, 500),
    (3, 1, 30, 900),
    (3, 2, 10, 400);

------------------------------------------------
INSERT INTO
    SuppliersContacts (SupplierId, ContactId)
VALUES (1, 1),
    (2, 2),
    (3, 3);

INSERT INTO
    SuppliersAddress (
        SupplierId,
        AddressId,
        AddressTypeId
    )
VALUES (1, 1, 1),
    (2, 2, 1),
    (3, 3, 1);

INSERT INTO
    ContactsPhoneNumbers (ContactId, PhoneId)
VALUES (1, 3),
    (2, 2),
    (3, 1);

INSERT INTO
    ContactsEmail (ContactId, EmailId)
VALUES (1, 1),
    (2, 2),
    (3, 3);