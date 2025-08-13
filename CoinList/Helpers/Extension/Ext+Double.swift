
import Foundation

extension Double {
    func formatPrice() -> String {
        if self > 0 {
            return String(format: "+$%.2f", self)
        } else {
            return String(format: "-$%.2f", abs(self))
        }
    }
    func formatPercentage() -> String {
        if self > 0 {
            return String(format: "+%.2f%%", self)
        } else {
            return String(format: "-%.2f%%", abs(self))
        }
    }
}
