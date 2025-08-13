
import UIKit

enum MontserratType: String {
    case regular = "Montserrat-Regular"
    case thin = "Montserrat-Thin"
    case extraLight = "Montserrat-ExtraLight"
    case light = "Montserrat-Light"
    case medium = "Montserrat-Medium"
    case semiBold = "Montserrat-SemiBold"
    case bold = "Montserrat-Bold"
    case extraBold = "Montserrat-ExtraBold"
    case black = "Montserrat-Black"
}


extension UIFont {
    static func montserrat(type: MontserratType, size: CGFloat) -> UIFont {
        return UIFont(name: type.rawValue, size: size) ?? .systemFont(ofSize: size)
    }
}



//"Montserrat-Regular", "Montserrat-Thin", "Montserrat-ExtraLight", "Montserrat-Light", "Montserrat-Medium", "Montserrat-SemiBold", "Montserrat-Bold", "Montserrat-ExtraBold", "Montserrat-Black"
