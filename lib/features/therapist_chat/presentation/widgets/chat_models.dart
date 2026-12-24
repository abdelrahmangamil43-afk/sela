class Contact {
  const Contact(this.name, this.role, this.avatar);
  final String name, role, avatar;
}

class ChildGroup {
  const ChildGroup(this.name, this.avatar, this.contacts);
  final String name, avatar;
  final List<Contact> contacts;
}
