  void addTransaction(Transaction tx) {
    transactions.add(tx);
    notifyListeners();
  }