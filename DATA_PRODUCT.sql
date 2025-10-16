USE devicedb_teste;

SHOW DATABASES;
select * from Pruducts;
DROP table Pruducts;
create database ProductsDB;
USE ProductsDB;
DROP database PruductsDB;

CREATE table Products(
			productID INT NOT NULL primary key,
            productName char(30),
            productType int,
            productDescription char(30),
			productPrice float,
            FOREIGN KEY(productType)references ProductType(productType)
);

CREATE table ProductType(
			productType int primary key,
            productTypeName char(20),
            productTypeDescription char(40)
);

CREATE table Person(
personID INT primary key,
personName char(20),
personCPF int );

CREATE table ProductSeller(
sellerID int primary key,
personID int,
productID int,
sellerDate datetime,
FOREIGN KEY (productID) REFERENCES Products(productID),
FOREIGN KEY (personID) REFERENCES Person(personID)
);


insert into Products(1, "notebook", );
insert into ProductType(productType, productTypeName, productTypeDescription)
values(1, 'Technologia', 'Notebook');








