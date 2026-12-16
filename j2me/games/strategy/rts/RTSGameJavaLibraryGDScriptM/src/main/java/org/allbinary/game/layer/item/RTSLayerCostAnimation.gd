# Generated Code Do Not Modify
# package org.allbinary.game.layer.item
class_name RTSLayerCostAnimation
extends JAnimation

const jinterfaces_RTSLayerCostAnimation = " TechEventListenerInterface UpdateMyFontInterface "
const jclassname_RTSLayerCostAnimation = "org.allbinary.game.layer.item.RTSLayerCostAnimation"
var logUtil = null
var primitiveLongUtil_pRTSLayerCostAnimation = null
var DOLLAR_pRTSLayerCostAnimation = "$"
var image_pRTSLayerCostAnimation = null
var layerInterfaceFactoryInterface_pRTSLayerCostAnimation = null
var myFontProcessor_pRTSLayerCostAnimation = null
var costString_pRTSLayerCostAnimation = null
var len_pRTSLayerCostAnimation = 0
var adjustedCostX_pRTSLayerCostAnimation = 0
var fontHeight_pRTSLayerCostAnimation = 0

func jfields_RTSLayerCostAnimation():
    self.logUtil = LogUtil.getInstance_0()
    self.primitiveLongUtil_pRTSLayerCostAnimation = PrimitiveLongUtil.createPowerOfTen_1(10000)
    self.myFontProcessor_pRTSLayerCostAnimation = UpdateMyFontProcessor.new().jinit_UpdateMyFontProcessor_1(self)
    self.costString_pRTSLayerCostAnimation = NullUtil.getInstance_0().NULL_CHAR_ARRAY
    return self

func jinit_RTSLayerCostAnimation_2(image, layerInterfaceFactoryInterface):
    super.jinit_JAnimation_0()
    self.jfields_RTSLayerCostAnimation()
    self.image_pRTSLayerCostAnimation = image
    self.layerInterfaceFactoryInterface_pRTSLayerCostAnimation = layerInterfaceFactoryInterface
    update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateMeasurement_1(graphics):
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fontHeight_pRTSLayerCostAnimation = font.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adjustedCostX_pRTSLayerCostAnimation = font.stringWidth_1(self.DOLLAR_pRTSLayerCostAnimation)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor_pRTSLayerCostAnimation = MyFontProcessor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEvent_1(event):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onTechEvent_1(event):
    while true:
        update_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, "onTechEvent", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    self.len_pRTSLayerCostAnimation = 0
    self.costString_pRTSLayerCostAnimation = self.primitiveLongUtil_pRTSLayerCostAnimation.getCharArray_1(self.layerInterfaceFactoryInterface_pRTSLayerCostAnimation.getCost_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.len_pRTSLayerCostAnimation = self.primitiveLongUtil_pRTSLayerCostAnimation.getCurrentTotalDigits_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintXY_3(graphics, x, y):
    self.myFontProcessor_pRTSLayerCostAnimation.process_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.paintXY_3(graphics, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adjustedCostY = (((int(self.image_pRTSLayerCostAnimation.getHeight_0() - self.fontHeight_pRTSLayerCostAnimation) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var xa = (((int(x + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    graphics.drawString_4(self.DOLLAR_pRTSLayerCostAnimation, xa, (((int(y + adjustedCostY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawChars_6(self.costString_pRTSLayerCostAnimation, 0, self.len_pRTSLayerCostAnimation, (((int(x + self.adjustedCostX_pRTSLayerCostAnimation) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + adjustedCostY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

