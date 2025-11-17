class User {
  final String name, chainName;
  final double price, change24;
  int id;
  User({
    required this.chainName,
    required this.name,
    required this.change24,
    required this.id,
    required this.price,
  });
}

List<User> userData = [
  User(id: 1,  name: "Bitcoin",        chainName: "BTC",  price: 68000.50, change24: 2.5),
  User(id: 2,  name: "Ethereum",       chainName: "ETH",  price: 3200.75,  change24: -1.2),
  User(id: 3,  name: "Solana",         chainName: "SOL",  price: 155.30,   change24: 4.1),
  User(id: 4,  name: "Ripple",         chainName: "XRP",  price: 0.52,     change24: -0.5),
  User(id: 5,  name: "Cardano",        chainName: "ADA",  price: 0.68,     change24: 1.8),
  User(id: 6,  name: "Dogecoin",       chainName: "DOGE", price: 0.15,     change24: 6.2),
  User(id: 7,  name: "Polkadot",       chainName: "DOT",  price: 7.40,     change24: -2.1),
  User(id: 8,  name: "Litecoin",       chainName: "LTC",  price: 82.10,    change24: 0.9),
  User(id: 9,  name: "Avalanche",      chainName: "AVAX", price: 42.30,    change24: 3.7),
  User(id: 10, name: "Chainlink",      chainName: "LINK", price: 14.90,    change24: -0.8),
  User(id: 11, name: "Polygon",        chainName: "MATIC",price: 0.74,     change24: 1.4),
  User(id: 12, name: "Tron",           chainName: "TRX",  price: 0.11,     change24: 0.3),
  User(id: 13, name: "Stellar",        chainName: "XLM",  price: 0.13,     change24: -1.0),
  User(id: 14, name: "Uniswap",        chainName: "UNI",  price: 6.80,     change24: 2.9),
  User(id: 15, name: "Cosmos",         chainName: "ATOM", price: 9.50,     change24: -3.4),
  User(id: 16, name: "VeChain",        chainName: "VET",  price: 0.03,     change24: 1.1),
  User(id: 17, name: "Monero",         chainName: "XMR",  price: 160.40,   change24: -0.7),
  User(id: 18, name: "Aptos",          chainName: "APT",  price: 11.30,    change24: 5.0),
  User(id: 19, name: "Near Protocol",  chainName: "NEAR", price: 6.20,     change24: 2.2),
  User(id: 20, name: "The Graph",      chainName: "GRT",  price: 0.28,     change24: -2.8),
];
