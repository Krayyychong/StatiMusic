//
//  FontExtension.swift
//  Statify
//
//  Created by Kray Personal on 03/02/2026.
//

import SwiftUI

extension Font {

    /// Creates a Helvetica font with specified size and weight
    static func custom(size: CGFloat, weight: Font.Weight = .regular) -> Font {
        let fontName: String
        switch weight {
        case .bold, .semibold, .heavy, .black:
            fontName = "Helvetica-Bold"
        case .light, .ultraLight, .thin:
            fontName = "Helvetica-Light"
        default:
            fontName = "Helvetica"
        }
        return .custom(fontName, size: size)
    }

    // MARK: - Predefined Styles

    static let largeTitle = Font.custom("Helvetica-Bold", size: 34)
    static let title1 = Font.custom("Helvetica-Bold", size: 28)
    static let title2 = Font.custom("Helvetica-Bold", size: 22)
    static let title3 = Font.custom("Helvetica-Bold", size: 20)
    static let headline = Font.custom("Helvetica-Bold", size: 17)
    static let body = Font.custom("Helvetica", size: 17)
    static let callout = Font.custom("Helvetica", size: 16)
    static let subheadline = Font.custom("Helvetica", size: 15)
    static let footnote = Font.custom("Helvetica", size: 13)
    static let caption1 = Font.custom("Helvetica", size: 12)
    static let caption2 = Font.custom("Helvetica", size: 11)
}
