use shopease_nosql;
db.products.insertMany([
  {
    "_id": "P001",
    "name": "Wireless Mouse",
    "category": "Electronics",
    "price": 499,
    "stock": 40,
    "attributes": {
      "connectivity": "2.4 GHz",
      "colour": "Black"
    }
  },
  {
    "_id": "P004",
    "name": "Cotton T-Shirt",
    "category": "Clothing",
    "price": 399,
    "stock": 40,
    "attributes": {
      "sizes": [
        "S",
        "M",
        "L"
      ],
      "fabric": "Cotton"
    }
  },
  {
    "_id": "P008",
    "name": "DBMS Textbook",
    "category": "Books",
    "price": 450,
    "stock": 40,
    "attributes": {
      "language": "English",
      "format": "Paperback"
    }
  }
]);
db.products.find({ category: "Electronics" });
db.products.find({ price: { $lt: 450 } });
