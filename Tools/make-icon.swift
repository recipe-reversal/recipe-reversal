// Draws the placeholder app icon: a barcode with a fork through the middle.
// Usage: swift Tools/make-icon.swift RecipeReversal/Assets.xcassets/AppIcon.appiconset/AppIcon.png
import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

let size = 1024
let space = CGColorSpace(name: CGColorSpace.sRGB)!
// noneSkipLast: the App Store rejects icons that carry an alpha channel.
let ctx = CGContext(
    data: nil, width: size, height: size, bitsPerComponent: 8, bytesPerRow: 0,
    space: space, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!

func color(_ r: Int, _ g: Int, _ b: Int) -> CGColor {
    CGColor(colorSpace: space, components: [CGFloat(r) / 255, CGFloat(g) / 255, CGFloat(b) / 255, 1])!
}

let gradient = CGGradient(
    colorsSpace: space,
    colors: [color(0x2A, 0x9D, 0x74), color(0x12, 0x4F, 0x3C)] as CFArray,
    locations: [0, 1])!
ctx.drawLinearGradient(
    gradient, start: CGPoint(x: 0, y: size), end: CGPoint(x: size, y: 0), options: [])

func roundedRect(_ rect: CGRect, radius: CGFloat) {
    ctx.addPath(CGPath(roundedRect: rect, cornerWidth: radius, cornerHeight: radius, transform: nil))
    ctx.fillPath()
}

// Barcode bars, left and right of the fork. Widths alternate bar, gap, bar, ...
ctx.setFillColor(color(0xFF, 0xFF, 0xFF))
let widths: [CGFloat] = [20, 14, 40, 14, 20, 26, 52, 14, 20, 14, 26]
func bars(from start: CGFloat, mirrored: Bool) {
    var x = start
    for (index, width) in widths.enumerated() {
        if index % 2 == 0 {
            let originX = mirrored ? x - width : x
            roundedRect(CGRect(x: originX, y: 272, width: width, height: 480), radius: 6)
        }
        x += mirrored ? -width : width
    }
}
bars(from: 132, mirrored: false)
bars(from: 892, mirrored: true)

// Fork: handle, shoulders, three tines.
ctx.setFillColor(color(0xFF, 0xD1, 0x66))
roundedRect(CGRect(x: 488, y: 180, width: 48, height: 380), radius: 24)
roundedRect(CGRect(x: 436, y: 500, width: 152, height: 110), radius: 44)
for x in [436, 493, 550] as [CGFloat] {
    roundedRect(CGRect(x: x, y: 560, width: 38, height: 284), radius: 19)
}

let url = URL(fileURLWithPath: CommandLine.arguments[1])
let dest = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(dest, ctx.makeImage()!, nil)
guard CGImageDestinationFinalize(dest) else { fatalError("could not write \(url.path)") }
