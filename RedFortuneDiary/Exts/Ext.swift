import Foundation
import SwiftUI

func backgroundGradient() -> LinearGradient {
    ThemeManager.currentTheme == .fire ? fireGradient : darkGradient
}
