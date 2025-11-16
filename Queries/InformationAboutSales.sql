SELECT *
FROM
    Suppliers
    INNER JOIN SuppliersContacts ON Suppliers.Id = SuppliersContacts.SupplierId
    INNER JOIN ContactPersons ON SuppliersContacts.ContactId = ContactPersons.Id
    INNER JOIN SuppliersAddress ON Suppliers.Id = SuppliersAddress.SupplierId
    INNER JOIN Address ON SuppliersAddress.AddressId = Address.Id;