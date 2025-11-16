SELECT *
FROM
    Suppliers
    INNER JOIN SuppliersContacts ON Suppliers.Id = SuppliersContacts.SupplierId
    INNER JOIN ContactPersons ON SuppliersContacts.ContactId = ContactPersons.Id
    INNER JOIN SuppliersAddress ON Suppliers.Id = SuppliersAddress.SupplierId
    INNER JOIN Address ON SuppliersAddress.AddressId = Address.Id
    INNER JOIN AddressTypes ON SuppliersAddress.AddressTypeId = AddressTypes.Id
    INNER JOIN PostalCodes ON Address.PostalCodeId = PostalCodes.Id
    INNER JOIN Cities ON PostalCodes.CityId = Cities.Id
    INNER JOIN ContactsEmail ON ContactPersons.Id = ContactsEmail.ContactId
    INNER JOIN EmailAddresses ON ContactsEmail.EmailId = EmailAddresses.Id
    INNER JOIN ContactsPhoneNumbers ON ContactPersons.Id = ContactsPhoneNumbers.ContactId
    INNER JOIN PhoneNumbers ON ContactsPhoneNumbers.PhoneId = PhoneNumbers.Id
    INNER JOIN SalesOrder ON Suppliers.Id = SalesOrder.SupplierId
    INNER JOIN OrderItems ON SalesOrder.Id = OrderItems.SaleId
    INNER JOIN Products ON OrderItems.ProductId = Products.Id;

SELECT
    Suppliers.Name AS Leverantör,
    AddressLine || ' ' || PostalCode || ' ' || City AS Adress,
    FirstName || ' ' || LastName AS Kontaktperson,
    Email,
    PhoneNumber,
    OrderDate,
    Value,
    Products.Name,
    Price AS PrisPerKg,
    Quantity,
    Price * Quantity AS Total
FROM
    Suppliers
    INNER JOIN SuppliersContacts ON Suppliers.Id = SuppliersContacts.SupplierId
    INNER JOIN ContactPersons ON SuppliersContacts.ContactId = ContactPersons.Id
    INNER JOIN SuppliersAddress ON Suppliers.Id = SuppliersAddress.SupplierId
    INNER JOIN Address ON SuppliersAddress.AddressId = Address.Id
    INNER JOIN AddressTypes ON SuppliersAddress.AddressTypeId = AddressTypes.Id
    INNER JOIN PostalCodes ON Address.PostalCodeId = PostalCodes.Id
    INNER JOIN Cities ON PostalCodes.CityId = Cities.Id
    INNER JOIN ContactsEmail ON ContactPersons.Id = ContactsEmail.ContactId
    INNER JOIN EmailAddresses ON ContactsEmail.EmailId = EmailAddresses.Id
    INNER JOIN ContactsPhoneNumbers ON ContactPersons.Id = ContactsPhoneNumbers.ContactId
    INNER JOIN PhoneNumbers ON ContactsPhoneNumbers.PhoneId = PhoneNumbers.Id
    INNER JOIN SalesOrder ON Suppliers.Id = SalesOrder.SupplierId
    INNER JOIN OrderItems ON SalesOrder.Id = OrderItems.SaleId
    INNER JOIN Products ON OrderItems.ProductId = Products.Id