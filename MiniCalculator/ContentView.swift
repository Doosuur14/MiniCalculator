//
//  ContentView.swift
//  MiniCalculator
//
//  Created by Faki Doosuur Doris on 17.09.2025.
//

import SwiftUI

struct ContentView: View {

    @State private var digit: String = ""
    @State private var result: String = ""
    @State private var firstNumber: Double?
    @State private var currentOperation: String?

    var body: some View {

        GeometryReader { geometry in
            VStack(spacing: 0) {
                VStack {
                    Text(digit)
                        .font(.title)
                        .foregroundColor(.white)
                        .background(.secondary)

                    Text(result)
                        .font(.title)
                        .foregroundColor(.white.opacity(0.7))
                        .background(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(20)
                .frame(height: geometry.size.height * 0.25)
                .background(.black)

                VStack(spacing: 10) {

                    let buttonSize = (geometry.size.width - 50) / 4

                    HStack(spacing: 10) {
                        CalculatorButton(label: "AC", color: .gray, size: buttonSize) {
                            clearAllDigits()
                        }
                        CalculatorButton(label: "⌫", size: buttonSize){
                            clearDigits()
                        }
                        CalculatorButton(label: "%", size: buttonSize) {
                            percentage(digit)
                        }
                        CalculatorButton(label: "/", color: .orange, size: buttonSize) {
                            setOperator("/")
                        }

                    }

                    HStack(spacing: 10) {
                        CalculatorButton(label: "7", size: buttonSize) {
                            appendDigit("7")
                        }
                        CalculatorButton(label: "8", size: buttonSize) {
                            appendDigit("8")
                        }
                        CalculatorButton(label: "9", size: buttonSize) {
                            appendDigit("9")
                        }
                        CalculatorButton(label: "*", color: .orange, size: buttonSize) {
                            setOperator("*")
                        }
                    }

                    HStack {
                        CalculatorButton(label: "4", size: buttonSize) {
                            appendDigit("4")
                        }
                        CalculatorButton(label: "5", size: buttonSize) {
                            appendDigit("5")
                        }
                        CalculatorButton(label: "6", size: buttonSize) {
                            appendDigit("6")
                        }
                        CalculatorButton(label: "-", color: .orange, size: buttonSize) {
                            setOperator("-")
                        }
                    }

                    HStack(spacing: 10) {
                        CalculatorButton(label: "1", size: buttonSize) {
                            appendDigit("1")
                        }
                        CalculatorButton(label: "2", size: buttonSize) {
                            appendDigit("2")
                        }
                        CalculatorButton(label: "3", size: buttonSize) {
                            appendDigit("3")
                        }
                        CalculatorButton(label: "+", color: .orange, size: buttonSize) {
                            setOperator("+")
                        }
                    }

                    HStack {

                        HStack(spacing: 10) {
                            CalculatorButton(label: ".", size: buttonSize) {
                                appendDigit(".")
                            }
                            CalculatorButton(label: "0", size: buttonSize ) {
                                appendDigit("0")
                            }

                        }

                        HStack(spacing: 10) {
                            CalculatorButton(label: "+/-", size: buttonSize ) {
                                addNegative(digit)
                            }
                            CalculatorButton(label: "=", color: .orange, size: buttonSize) {
                                calculate()
                            }
                        }
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.secondary)

            }
            .ignoresSafeArea()
            .background(.secondary)
        }
    }

    func clearDigits() {
        guard digit.isEmpty == false else { return }
        digit.removeLast()
    }

    func clearAllDigits() {
        guard digit.isEmpty == false else { return }
        digit = ""
        result = ""
    }
    func addNegative(_ number: String) {
        guard digit.isEmpty == false else { return }
        digit = "-" + number

    }

    func appendDigit(_ newDigit: String) {
        if digit == "0" {
            digit = newDigit
        }
        self.digit += newDigit
    }

    func setOperator(_ operator: String) {
         firstNumber = Double(digit)
        currentOperation = `operator`
        digit = ""
    }

    func percentage(_ number: String) {
        guard digit.isEmpty == false else { return }
        result = String(Double(number) ?? 0 / 100)
    }

    func calculate() {
        guard let first = firstNumber, let second = Double(digit), let operation = currentOperation else {
            return
        }
        switch operation {
        case "+":
            result = String(first + second)
        case "-":
            result = String(first - second)
       case "*":
            result = String(first * second)
        case "/":
            result = String(first / second)
        default:
            break
        }
        digit = result
        firstNumber = nil
        currentOperation = nil
    }
}

#Preview {
    ContentView()
}
