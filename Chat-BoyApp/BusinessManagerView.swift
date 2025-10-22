//
//  BusinessManagerView.swift
//  Chat-BoyApp
//
//  Created by Griselda Bassette on 10/20/25.
//
import SwiftUI

struct BusinessManagerView: View {
    //inputs you can change per game
    @State private var ticketPrice: Double = 8.0
    @State private var attendance: Double = 400
    
    //Running list of expenses
    @State private var expenses: [Expense] = MockData.expense
    @State private var showingAddExpense = false
    
    private var revenue: Double { ticketPrice * attendance }
    private var totalExpenses: Double { expenses.map(\.amount).reduce(0, +) }
    private var profit: Double { revenue - totalExpenses }
    private var splitPerSchool: Double { profit / 2.0 }
    }

var body: some View {
    NavigationStack {
        Form {
            //income
            
            Section("Game Income") {
                LabeledValueRow(label: "Ticket Price",
                                value: ticketPrice.formatted(.currency(code: "USD")))
                Slider(value: $ticketPrice, in: 0...50, step: 0.5)
                
                LabeledValueRow(label: "Attendance",
                                value: Int(attendance).formatted())
                Slider(value: $attendance, in: 0...20000, step: 10)
                
                LabeledValueRow(label: "Revenue",
                                value: revenue.formatted(.currency(code: "USD")),
                                bold: true)
            }
            //expenses
            Section("Expenses") {
                if expenses.isEmpty {
                    Text("No expenses yet")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(expenses) { exp in
                        HStack {
                            Text(exp.label)
                            Spacer()
                            Text(exp.amount.formatted(.currency(code: "USD")))
                        }
                    }
                    .onDeleten { offsets in
                        expenses.remove(atOffsets: offsets)
                        
                    }
                }
                Button {
                    showingAddExpense = true
                } label: {
                    Label("Add Expense", systemImage: "plus.circle")
                }
            }
            //totals
            
            Section("Totals") {
                LabeledValueRow(label: "Total Expenses",
                                value: totalExpenses.formatted(code: "USD")),
                LabeledValueRow(label: "Profit",
                                valueColor: profit >= 0 ? .green : .red,
                                bold: true)
                LabeledValueRow(label: "Each School Receives (50/50)",
                                value: splitPerSchool.formatted(.currency(code: "USD"))
                                bold: true)
                /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Action@*/ /*@END_MENU_TOKEN@*/
            }
            
        }
        .navigationTitle("Business Manager")
        .toolbar { EditButton() }
        .sheet(isPresented: $showingAddExpense) {
            AddExpenseView { newExpense in
                expenses.append?(newExpense)
                
            }
            }
        }
    }
}
 //small reusable row for label / value pairs

private struct LabeledValueRow: View {
    let label: String
    let value: String
    var valueColor: Color = .primary
    var bold: Bool = false
    
    var body: some View {
        HStack {
            Text(label)
            Spacer()
            Text(value)
                .foregroundStyle(valueColor)
                .fontWeight(bold ? .semibold : .regular)
        }
    }
}
struct AddExpenseView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var label: String = ""
    @State private var amountText: String = ""
    var onAdd: (Expense) -> Void
    
    var validAmount: Double? { Double(amountText.filter { "0123456789.".contains($0) }) }
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Label (e.g., Officials, Security, Bus)", text: $label)
                TextField("Amount (e.g., 250.00)", text: $amountText)
                    .keyboardType(.decimalPad)
                
            }
            .navigationTitle("Add Expense")
            .toolbar {
                ToolbarItem(placement: cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let amount = validAmount ?? 0
                        onAdd(.init(label: label.isEmpty ? "Expense" : label, amount: amount))
                        dismiss()
                    }
                    .disabled(label.trimmingCharacters(in: .whitespaces).isEmpty || validAmount == nil)
                    
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}
#Preview {
    BusinessManagerView
}
