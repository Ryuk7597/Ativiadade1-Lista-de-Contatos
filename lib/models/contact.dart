class Contact {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String address;

  Contact({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address
  });

factory Contact.fromMap(Map<String, dynamic> json) => new Contact(
  id: json['id'],
  name: json['name'],
  email: json['email'],
  phone: json['phone'],
  address: json['address'],
);

Map<String, dynamic> toMap(){
  return {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'address': address,
  };
}

}
