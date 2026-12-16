# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name MultiSelectPaintable
extends SelectionHudPaintable

const jinterfaces_MultiSelectPaintable = " "
const jclassname_MultiSelectPaintable = "org.allbinary.game.layer.MultiSelectPaintable"
var rootNameList_pMultiSelectPaintable = null
var totalCharArray_pMultiSelectPaintable = null
var rootNamesString_pMultiSelectPaintable = null
var TOTAL_pMultiSelectPaintable = "Total Selected: "
var backgroundColor_pMultiSelectPaintable = 0
var totalWidth_pMultiSelectPaintable = 0
var textLine2Y_pMultiSelectPaintable = 0

func jfields_MultiSelectPaintable():
    self.rootNameList_pMultiSelectPaintable = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.totalCharArray_pMultiSelectPaintable = NullUtil.getInstance_0().NULL_CHAR_ARRAY
    self.rootNamesString_pMultiSelectPaintable = StringUtil.getInstance_0().EMPTY_STRING
    self.backgroundColor_pMultiSelectPaintable = J.d_intValue_0(BasicColorFactory.getInstance_0().GREY)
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
    self.totalWidth_pMultiSelectPaintable = font.stringWidth_1(self.TOTAL_pMultiSelectPaintable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textLine2Y_pMultiSelectPaintable = ((self.y + font.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_1(list):
    clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalCharArray_pMultiSelectPaintable = getPrimitiveLongUtil_0().getCharArray_1(size)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var rtsLayer = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (not self.rootNameList_pMultiSelectPaintable.contains_1(rtsLayer.getRootName_0())):
                self.rootNameList_pMultiSelectPaintable.add_1(rtsLayer.getRootName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var COMMA_SEP = CommonSeps.getInstance_0().COMMA_SEP
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(self.rootNameList_pMultiSelectPaintable.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var rootName = self.rootNameList_pMultiSelectPaintable.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(rootName)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (index != 0):
                stringBuffer.append_1(COMMA_SEP)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rootNamesString_pMultiSelectPaintable = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func clear_0():
    self.rootNameList_pMultiSelectPaintable.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    graphics.setColor_1(self.backgroundColor_pMultiSelectPaintable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawRect_4(getX_0(), self.y, getWidth_0(), getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.setColor_1(getColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.TOTAL_pMultiSelectPaintable, self.textX, self.y, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawChars_6(self.totalCharArray_pMultiSelectPaintable, 0, getPrimitiveLongUtil_0().getCurrentTotalDigits_0(), (self.textX + self.totalWidth_pMultiSelectPaintable), self.y, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.rootNamesString_pMultiSelectPaintable, self.textX, self.textLine2Y_pMultiSelectPaintable, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

