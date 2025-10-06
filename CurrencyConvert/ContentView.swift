import SwiftUI

struct ContentView: View {
    @State private var amount: String = ""
    @State private var fromCurrency = 0
    @State private var toCurrency = 1
    @State private var convertedAmount: Double = 0

    let currencies = ["USD", "EUR", "GBP", "JPY", "CAD", "AUD", "CHF", "CNY", "INR"]
    let exchangeRates: [String: Double] = [
        "USD": 1.0,
        "EUR": 0.92,
        "GBP": 0.79,
        "JPY": 149.50,
        "CAD": 1.36,
        "AUD": 1.53,
        "CHF": 0.88,
        "CNY": 7.24,
        "INR": 83.12
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.green.opacity(0.6), Color.blue.opacity(0.6)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 30) {
                Text("Currency Convert")
                    .font(.system(size: 38, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.top, 50)

                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Amount")
                            .foregroundColor(.white)
                            .font(.headline)

                        TextField("Enter amount", text: $amount)
                            .keyboardType(.decimalPad)
                            .padding()
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(10)
                            .onChange(of: amount) { _ in
                                convertCurrency()
                            }
                    }

                    HStack(spacing: 15) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("From")
                                .foregroundColor(.white)
                                .font(.headline)

                            Picker("From Currency", selection: $fromCurrency) {
                                ForEach(0..<currencies.count, id: \.self) { index in
                                    Text(currencies[index])
                                }
                            }
                            .pickerStyle(.menu)
                            .padding()
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(10)
                            .onChange(of: fromCurrency) { _ in
                                convertCurrency()
                            }
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("To")
                                .foregroundColor(.white)
                                .font(.headline)

                            Picker("To Currency", selection: $toCurrency) {
                                ForEach(0..<currencies.count, id: \.self) { index in
                                    Text(currencies[index])
                                }
                            }
                            .pickerStyle(.menu)
                            .padding()
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(10)
                            .onChange(of: toCurrency) { _ in
                                convertCurrency()
                            }
                        }
                    }
                }
                .padding(.horizontal)

                Button(action: {
                    let temp = fromCurrency
                    fromCurrency = toCurrency
                    toCurrency = temp
                    convertCurrency()
                }) {
                    HStack {
                        Image(systemName: "arrow.left.arrow.right")
                        Text("Swap Currencies")
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.orange)
                    .cornerRadius(15)
                }
                .padding(.horizontal)

                if convertedAmount > 0 {
                    VStack(spacing: 15) {
                        Text("Converted Amount")
                            .font(.headline)
                            .foregroundColor(.white)

                        Text(String(format: "%.2f %@", convertedAmount, currencies[toCurrency]))
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.white)

                        Text("1 \(currencies[fromCurrency]) = \(String(format: "%.4f", getExchangeRate())) \(currencies[toCurrency])")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .padding()
                    .background(Color.white.opacity(0.2))
                    .cornerRadius(20)
                    .padding(.horizontal)
                }

                Spacer()
            }
        }
    }

    func convertCurrency() {
        guard let amountValue = Double(amount), amountValue > 0 else {
            convertedAmount = 0
            return
        }

        let rate = getExchangeRate()
        convertedAmount = amountValue * rate
    }

    func getExchangeRate() -> Double {
        let fromRate = exchangeRates[currencies[fromCurrency]] ?? 1.0
        let toRate = exchangeRates[currencies[toCurrency]] ?? 1.0
        return toRate / fromRate
    }
}

#Preview {
    ContentView()
}
