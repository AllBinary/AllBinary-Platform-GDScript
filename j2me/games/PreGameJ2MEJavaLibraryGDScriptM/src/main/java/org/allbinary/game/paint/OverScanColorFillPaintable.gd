# Generated Code Do Not Modify
# package org.allbinary.game.paint
class_name OverScanColorFillPaintable
extends ColorFillPaintable

const jinterfaces_OverScanColorFillPaintable = " "
const jclassname_OverScanColorFillPaintable = "org.allbinary.game.paint.OverScanColorFillPaintable"

func jfields_OverScanColorFillPaintable():
    return self

func jinit_OverScanColorFillPaintable_1(basicColor):
    super.jinit_ColorFillPaintable_1(basicColor)
    self.jfields_OverScanColorFillPaintable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func paint_1(graphics):
    graphics.setColor_1(self.colorP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.fillRect_4((((int(-graphics.getClipX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-graphics.getClipY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(self.displayInfoSingleton.getLastWidth_0() + ((((int(graphics.getClipX_0() * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(self.displayInfoSingleton.getLastHeight_0() + ((((int(graphics.getClipY_0() * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

