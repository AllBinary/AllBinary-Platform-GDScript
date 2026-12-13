# Generated Code Do Not Modify
# package org.allbinary.game.paint
class_name FullScreenPaintable
extends Paintable

const jinterfaces_FullScreenPaintable = " UpdateMyFontInterface "
const jclassname_FullScreenPaintable = "org.allbinary.game.paint.FullScreenPaintable"
var displayInfo = null
var myFontProcessor = null
var FULLSCREEN_TEXT = "F11 - Toggle Fullscreen"
var anchor = 0
var Y = 0
var beginWidth = 0

func jfields_FullScreenPaintable():
    self.displayInfo = DisplayInfoSingleton.getInstance_0()
    self.myFontProcessor = UpdateMyFontProcessor.new().jinit_UpdateMyFontProcessor_1(self)
    self.anchor = Anchor.jget_TOP_LEFT()
    return self

static func getInstance_0():
    return FullScreenPaintable.new().jinit_FullScreenPaintable_0()

func jinit_FullScreenPaintable_0():
    super.jinit_Paintable_0()
    self.jfields_FullScreenPaintable()
    pass
    return self

func updateMeasurement_1(graphics):
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.Y = (((int(4 * font.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.beginWidth = ((font.stringWidth_1(self.FULLSCREEN_TEXT) >> (1 & 31)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor = MyFontProcessor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    self.myFontProcessor.process_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var halfWidth = self.displayInfo.getLastHalfWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = self.displayInfo.getLastHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.FULLSCREEN_TEXT, (((int(halfWidth - self.beginWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(height - self.Y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.anchor)
    if JThrowable.any_pending and JThrowable.pending != null: return

