#!/usr/bin/env swift
import AppKit

// Full-bleed for the app bundle (macOS masks it); rounded for the README.
let args = Array(CommandLine.arguments.dropFirst())
let output = URL(fileURLWithPath: args.first ?? "icon-1024.png")
let badge = args.dropFirst().contains("--badge")
let size = badge ? 320 : 1024
let canvas: CGFloat = 1024
let bounds = CGRect(x: 0, y: 0, width: canvas, height: canvas)

func color(_ rgb: UInt32) -> NSColor {
    NSColor(srgbRed: CGFloat((rgb >> 16) & 255) / 255,
            green: CGFloat((rgb >> 8) & 255) / 255,
            blue: CGFloat(rgb & 255) / 255, alpha: 1)
}

let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: size, pixelsHigh: size,
    bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
    colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
rep.size = NSSize(width: canvas, height: canvas)
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
NSGraphicsContext.current!.cgContext.clear(bounds)

if badge {
    NSBezierPath(roundedRect: bounds.insetBy(dx: 12, dy: 12), xRadius: 224, yRadius: 224).addClip()
}
color(0x12161A).setFill()
bounds.fill()

func stroke(_ rgb: UInt32, width: CGFloat, make: (NSBezierPath) -> Void) {
    let path = NSBezierPath()
    path.lineCapStyle = .round
    path.lineJoinStyle = .round
    path.lineWidth = width
    make(path)
    color(rgb).setStroke()
    path.stroke()
}

// The glass of the screen, open where the mark crosses it.
stroke(0xD7E4E8, width: 34) { path in
    path.move(to: CGPoint(x: 196, y: 470))
    path.line(to: CGPoint(x: 196, y: 730))
    path.curve(to: CGPoint(x: 266, y: 800), controlPoint1: CGPoint(x: 196, y: 769), controlPoint2: CGPoint(x: 227, y: 800))
    path.line(to: CGPoint(x: 390, y: 800))
    path.move(to: CGPoint(x: 634, y: 224))
    path.line(to: CGPoint(x: 758, y: 224))
    path.curve(to: CGPoint(x: 828, y: 294), controlPoint1: CGPoint(x: 797, y: 224), controlPoint2: CGPoint(x: 828, y: 255))
    path.line(to: CGPoint(x: 828, y: 470))
}

// A circle a pen didn't quite close. The gap sits low, so the mark still reads as a ring.
stroke(0xFF4B3A, width: 68) { path in
    path.appendArc(withCenter: CGPoint(x: 512, y: 530), radius: 188, startAngle: 318, endAngle: 286, clockwise: false)
}

NSGraphicsContext.restoreGraphicsState()
try rep.representation(using: .png, properties: [:])!.write(to: output)
