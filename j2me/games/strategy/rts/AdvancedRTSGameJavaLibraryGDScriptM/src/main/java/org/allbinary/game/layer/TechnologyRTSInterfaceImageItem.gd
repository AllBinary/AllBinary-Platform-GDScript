# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name TechnologyRTSInterfaceImageItem
extends ABCustomImageItem

const jinterfaces_TechnologyRTSInterfaceImageItem = " UpdateMyFontInterface "
const jclassname_TechnologyRTSInterfaceImageItem = "org.allbinary.game.layer.TechnologyRTSInterfaceImageItem"
var rtsInterface_pTechnologyRTSInterfaceImageItem = null
var primitiveLongUtil_pTechnologyRTSInterfaceImageItem = null
var LEVEL_pTechnologyRTSInterfaceImageItem = "Level"
var COST_pTechnologyRTSInterfaceImageItem = "Cost"
var DOLLAR_pTechnologyRTSInterfaceImageItem = "$"
var myFontProcessor_pTechnologyRTSInterfaceImageItem = null
var costString_pTechnologyRTSInterfaceImageItem = null
var costLength_pTechnologyRTSInterfaceImageItem = 0
var levelString_pTechnologyRTSInterfaceImageItem = null
var levelLength_pTechnologyRTSInterfaceImageItem = 0
var adjustedCostLabelY_pTechnologyRTSInterfaceImageItem = 0
var adjustedCostX_pTechnologyRTSInterfaceImageItem = 0
var adjustedCostY_pTechnologyRTSInterfaceImageItem = 0
var adjustedLevelX_pTechnologyRTSInterfaceImageItem = 0
var adjustedLevelY_pTechnologyRTSInterfaceImageItem = 0

func jfields_TechnologyRTSInterfaceImageItem():
    self.primitiveLongUtil_pTechnologyRTSInterfaceImageItem = PrimitiveLongUtil.createPowerOfTen_1(10000)
    self.myFontProcessor_pTechnologyRTSInterfaceImageItem = UpdateMyFontProcessor.new().jinit_UpdateMyFontProcessor_1(self)
    self.costString_pTechnologyRTSInterfaceImageItem = CharArrayFactory.getInstance_0().getZeroCharArray_0()
    self.levelString_pTechnologyRTSInterfaceImageItem = CharArrayFactory.getInstance_0().getZeroCharArray_0()
    return self

func jinit_TechnologyRTSInterfaceImageItem_6(label, img, layout, altText, basicColor, rtsInterface):
    super.jinit_ABCustomImageItem_6(label, img, layout, altText, basicColor, 0)
    self.jfields_TechnologyRTSInterfaceImageItem()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rtsInterface_pTechnologyRTSInterfaceImageItem = rtsInterface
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
    self.adjustedCostLabelY_pTechnologyRTSInterfaceImageItem = (((-self.yOffset) + imageHeight) - ((((int(3 * fontHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    self.adjustedCostY_pTechnologyRTSInterfaceImageItem = (((-self.yOffset) + imageHeight) - ((((int(2 * fontHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    self.adjustedCostX_pTechnologyRTSInterfaceImageItem = (((int(2 + ((((int(J.s_length_0(self.DOLLAR_pTechnologyRTSInterfaceImageItem) * ((((int(fontHeight - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adjustedLevelY_pTechnologyRTSInterfaceImageItem = (((-self.yOffset) + imageHeight) - fontHeight)
    self.adjustedLevelX_pTechnologyRTSInterfaceImageItem = (((int(2 + ((((int(J.s_length_0(self.LEVEL_pTechnologyRTSInterfaceImageItem) * ((((int(fontHeight - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor_pTechnologyRTSInterfaceImageItem = MyFontProcessor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getRtsInterface_0():
    return self.rtsInterface_pTechnologyRTSInterfaceImageItem

func update_0():
    self.costString_pTechnologyRTSInterfaceImageItem = self.primitiveLongUtil_pTechnologyRTSInterfaceImageItem.getCharArray_1(getRtsInterface_0().getUpgradeCost_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.levelString_pTechnologyRTSInterfaceImageItem = self.primitiveLongUtil_pTechnologyRTSInterfaceImageItem.getCharArray_1(getRtsInterface_0().getLevel_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintXY_3(graphics, x, y):
    self.myFontProcessor_pTechnologyRTSInterfaceImageItem.process_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.paintXY_3(graphics, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var xa = (((int(x + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    graphics.drawString_4(self.COST_pTechnologyRTSInterfaceImageItem, xa, (((int(y + self.adjustedCostLabelY_pTechnologyRTSInterfaceImageItem) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.DOLLAR_pTechnologyRTSInterfaceImageItem, xa, (((int(y + self.adjustedCostY_pTechnologyRTSInterfaceImageItem) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawChars_6(self.costString_pTechnologyRTSInterfaceImageItem, 0, self.costLength_pTechnologyRTSInterfaceImageItem, (((int(x + self.adjustedCostX_pTechnologyRTSInterfaceImageItem) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.adjustedCostY_pTechnologyRTSInterfaceImageItem) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.LEVEL_pTechnologyRTSInterfaceImageItem, xa, (((int(y + self.adjustedLevelY_pTechnologyRTSInterfaceImageItem) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawChars_6(self.levelString_pTechnologyRTSInterfaceImageItem, 0, self.levelLength_pTechnologyRTSInterfaceImageItem, (((int(x + self.adjustedLevelX_pTechnologyRTSInterfaceImageItem) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.adjustedLevelY_pTechnologyRTSInterfaceImageItem) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

