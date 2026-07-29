import AppKit

// 防災チェックのアプリアイコン(1024x1024)を生成する。
// 緑地に白のチェックマーク円と持ち出し袋を模した図形。

let size = CGSize(width: 1024, height: 1024)
let image = NSImage(size: size)
image.lockFocus()

guard let ctx = NSGraphicsContext.current?.cgContext else {
    fatalError("no graphics context")
}

// 背景: 深緑→緑のグラデーション
let colors = [
    NSColor(calibratedRed: 0.05, green: 0.36, blue: 0.24, alpha: 1).cgColor,
    NSColor(calibratedRed: 0.13, green: 0.60, blue: 0.38, alpha: 1).cgColor,
] as CFArray
let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                          colors: colors, locations: [0, 1])!
ctx.drawLinearGradient(gradient,
                       start: CGPoint(x: 0, y: size.height),
                       end: CGPoint(x: size.width, y: 0),
                       options: [])

// 中央の白丸(縁)
let circleRect = CGRect(x: 187, y: 187, width: 650, height: 650)
ctx.setStrokeColor(NSColor.white.cgColor)
ctx.setLineWidth(56)
ctx.strokeEllipse(in: circleRect)

// チェックマーク
let check = NSBezierPath()
check.move(to: NSPoint(x: 350, y: 512))
check.line(to: NSPoint(x: 475, y: 385))
check.line(to: NSPoint(x: 690, y: 630))
check.lineWidth = 72
check.lineCapStyle = .round
check.lineJoinStyle = .round
NSColor.white.setStroke()
check.stroke()

image.unlockFocus()

guard let tiff = image.tiffRepresentation,
      let rep = NSBitmapImageRep(data: tiff),
      let png = rep.representation(using: .png, properties: [:]) else {
    fatalError("png encode failed")
}

let out = URL(fileURLWithPath: CommandLine.arguments.count > 1
    ? CommandLine.arguments[1]
    : "icon1024.png")
try! png.write(to: out)
print("wrote \(out.path) (\(png.count) bytes)")
