# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name MultiSelectPaintable
extends SelectionHudPaintable

const jinterfaces_MultiSelectPaintable = " "
const jclassname_MultiSelectPaintable = "org.allbinary.game.layer.MultiSelectPaintable"
var rootNameList = null
var totalCharArray = null
var rootNamesString = null
var TOTAL = "Total Selected: "
var backgroundColor = 0
var totalWidth = 0
var textLine2Y = 0

func jfields_MultiSelectPaintable():
    self.rootNameList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.totalCharArray = NullUtil.getInstance_0().NULL_CHAR_ARRAY
    self.rootNamesString = StringUtil.getInstance_0().EMPTY_STRING
    self.backgroundColor = J.d_intValue_0(BasicColorFactory.getInstance_0().GREY)
    return self

func jinit_MultiSelectPaintable_0():
    super.jinit_SelectionHudPaintable_0()
    self.jfields_MultiSelectPaintable()
    pass
    return self

func updateMeasurement_1(graphics):
    super.updateMeasurement_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalWidth = font.stringWidth_1(self.TOTAL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textLine2Y = ((self.y + font.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_1(list):
    clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalCharArray = getPrimitiveLongUtil_0().getCharArray_1(size)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var rtsLayer = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (not self.rootNameList.contains_1(rtsLayer.getRootName_0())):
                self.rootNameList.add_1(rtsLayer.getRootName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var COMMA_SEP = CommonSeps.getInstance_0().COMMA_SEP
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(self.rootNameList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var rootName = self.rootNameList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(rootName)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (index != 0):
                stringBuffer.append_1(COMMA_SEP)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rootNamesString = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func clear_0():
    self.rootNameList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    graphics.setColor_1(self.backgroundColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawRect_4(getX_0(), self.y, getWidth_0(), getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.setColor_1(getColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.TOTAL, self.textX, self.y, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawChars_6(self.totalCharArray, 0, getPrimitiveLongUtil_0().getCurrentTotalDigits_0(), (self.textX + self.totalWidth), self.y, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.rootNamesString, self.textX, self.textLine2Y, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

