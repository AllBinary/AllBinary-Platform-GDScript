# Generated Code Do Not Modify
# package org.allbinary.game.layer.item
class_name RTSLayerTextAnimation
extends JAnimation

const jinterfaces_RTSLayerTextAnimation = " UpdateMyFontInterface "
const jclassname_RTSLayerTextAnimation = "org.allbinary.game.layer.item.RTSLayerTextAnimation"
var image = null
var text = null
var myFontProcessor = null
var fontHeight = 0

func jfields_RTSLayerTextAnimation():
    self.myFontProcessor = UpdateMyFontProcessor.new().jinit_UpdateMyFontProcessor_1(self)
    return self

func jinit_RTSLayerTextAnimation_2(text, image):
    super.jinit_JAnimation_0()
    self.jfields_RTSLayerTextAnimation()
    self.text = text
    self.image = image
    return self

func updateMeasurement_1(graphics):
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fontHeight = font.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor = MyFontProcessor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintXY_3(graphics, x, y):
    self.myFontProcessor.process_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.paintXY_3(graphics, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adjustedCostY = (((int(self.image.getHeight_0() - self.fontHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.text, x, (((int(y + adjustedCostY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

