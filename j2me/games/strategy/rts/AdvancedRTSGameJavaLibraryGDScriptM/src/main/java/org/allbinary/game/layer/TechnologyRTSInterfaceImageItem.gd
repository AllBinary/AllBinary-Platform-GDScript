# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name TechnologyRTSInterfaceImageItem
extends ABCustomImageItem

const jinterfaces_TechnologyRTSInterfaceImageItem = " UpdateMyFontInterface "
const jclassname_TechnologyRTSInterfaceImageItem = "org.allbinary.game.layer.TechnologyRTSInterfaceImageItem"
var rtsInterface = null
var primitiveLongUtil = null
var LEVEL = "Level"
var COST = "Cost"
var DOLLAR = "$"
var myFontProcessor = null
var costString = null
var costLength = 0
var levelString = null
var levelLength = 0
var adjustedCostLabelY = 0
var adjustedCostX = 0
var adjustedCostY = 0
var adjustedLevelX = 0
var adjustedLevelY = 0

func jfields_TechnologyRTSInterfaceImageItem():
    self.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen_1(10000)
    self.myFontProcessor = UpdateMyFontProcessor.new().jinit_UpdateMyFontProcessor_1(self)
    self.costString = CharArrayFactory.getInstance_0().getZeroCharArray_0()
    self.levelString = CharArrayFactory.getInstance_0().getZeroCharArray_0()
    return self

func jinit_TechnologyRTSInterfaceImageItem_6(label, img, layout, altText, basicColor, rtsInterface):
    super.jinit_ABCustomImageItem_6(label, img, layout, altText, basicColor, 0)
    self.jfields_TechnologyRTSInterfaceImageItem()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rtsInterface = rtsInterface
    update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateMeasurement_1(graphics):
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fontHeight = font.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageHeight = 0
    var image = getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(image, NullImage.jget_NULL_IMAGE()):
        imageHeight = image.getHeight_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adjustedCostLabelY = (((-self.yOffset) + imageHeight) - ((((int(3 * fontHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    self.adjustedCostY = (((-self.yOffset) + imageHeight) - ((((int(2 * fontHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    self.adjustedCostX = (((int(2 + ((((int(J.s_length_0(self.DOLLAR) * ((((int(fontHeight - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adjustedLevelY = (((-self.yOffset) + imageHeight) - fontHeight)
    self.adjustedLevelX = (((int(2 + ((((int(J.s_length_0(self.LEVEL) * ((((int(fontHeight - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor = MyFontProcessor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getRtsInterface_0():
    return self.rtsInterface

func update_0():
    self.costString = self.primitiveLongUtil.getCharArray_1(getRtsInterface_0().getUpgradeCost_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.levelString = self.primitiveLongUtil.getCharArray_1(getRtsInterface_0().getLevel_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintXY_3(graphics, x, y):
    self.myFontProcessor.process_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.paintXY_3(graphics, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var xa = (((int(x + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    graphics.drawString_4(self.COST, xa, (((int(y + self.adjustedCostLabelY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.DOLLAR, xa, (((int(y + self.adjustedCostY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawChars_6(self.costString, 0, self.costLength, (((int(x + self.adjustedCostX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.adjustedCostY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.LEVEL, xa, (((int(y + self.adjustedLevelY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawChars_6(self.levelString, 0, self.levelLength, (((int(x + self.adjustedLevelX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.adjustedLevelY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

