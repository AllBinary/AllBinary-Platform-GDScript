# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name UpgradableRTSLayerHudPaintable
extends SelectionHudPaintable

const jinterfaces_UpgradableRTSLayerHudPaintable = " "
const jclassname_UpgradableRTSLayerHudPaintable = "org.allbinary.game.layer.UpgradableRTSLayerHudPaintable"
var PERCENT = "%"
var rtsLayer = null
var costY = 0
var costY1 = 0
var percentCompleteX2 = 0
var rtsLayerCompositePaintableLateInit = null
var charHeight = 0
var charWidth = 0
var percentComplete = 0
var percentCompleteX = 0
var percentCompleteArray = null
var currentTotalDigits = 0
static var instance = null
static func jget_instance():
    jclinit_UpgradableRTSLayerHudPaintable()
    return instance
static func jset_instance(value):
    jclinit_UpgradableRTSLayerHudPaintable()
    instance = value
    return value

static var jclinitstate_UpgradableRTSLayerHudPaintable = false
static func jclinit_UpgradableRTSLayerHudPaintable():
    if jclinitstate_UpgradableRTSLayerHudPaintable:
        return
    jclinitstate_UpgradableRTSLayerHudPaintable = true
    instance = UpgradableRTSLayerHudPaintable.new().jinit_UpgradableRTSLayerHudPaintable_0()

func jfields_UpgradableRTSLayerHudPaintable():
    self.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance_0()
    self.percentCompleteArray = CharArrayFactory.getInstance_0().getZeroCharArray_0()
    return self

static func getInstance_0():
    jclinit_UpgradableRTSLayerHudPaintable()
    return UpgradableRTSLayerHudPaintable.instance

func jinit_UpgradableRTSLayerHudPaintable_0():
    jclinit_UpgradableRTSLayerHudPaintable()
    super.jinit_SelectionHudPaintable_0()
    self.jfields_UpgradableRTSLayerHudPaintable()
    pass
    return self

func updateMeasurement_1(graphics):
    super.updateMeasurement_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.charHeight = font.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.charWidth = MyFontProcessor.defaultCharWidth_1(font)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    super.update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonButtons = CommonButtons.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.costY = ((self.y + commonButtons.STANDARD_BUTTON_SIZE))
    self.costY1 = (((self.y + commonButtons.STANDARD_BUTTON_SIZE) - self.charHeight))
    self.percentCompleteX2 = ((self.imageX + commonButtons.STANDARD_BUTTON_SIZE) - self.charWidth)
    var displayInfoSingleton = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (displayInfoSingleton.getLastWidth_0() > 320):
        self.rtsLayerCompositePaintableLateInit = UpgradableWideRTSLayerPaintable.new().jinit_UpgradableWideRTSLayerPaintable_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.rtsLayerCompositePaintableLateInit = RTSLayerCompositePaintable.new().jinit_RTSLayerCompositePaintable_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSelectionInfo_0():
    var rtsLayer = getRtsLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerCompositePaintableLateInit.update_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setAnimationInterface_1(rtsLayer.getVerticleBuildAnimationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setName_1(rtsLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateInfo_0():
    var rtsLayer = getRtsLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.percentComplete = rtsLayer.getPercentComplete_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.percentComplete < 10):
        self.percentCompleteX = 32
    elif (self.percentComplete < 100):
        self.percentCompleteX = 24
    else:
        self.percentCompleteX = 16
    self.percentCompleteArray = getPrimitiveLongUtil_0().getCharArray_1(self.percentComplete)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentTotalDigits = getPrimitiveLongUtil_0().getCurrentTotalDigits_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerCompositePaintableLateInit.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawChars_6(self.percentCompleteArray, 0, self.currentTotalDigits, (self.imageX + self.percentCompleteX), self.costY, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.PERCENT, self.percentCompleteX2, self.costY, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getAnimationInterface_0().paintXY_3(graphics, self.imageX, self.y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRtsLayer_1(rtsLayer):
    self.rtsLayer = rtsLayer

func getRtsLayer_0():
    return self.rtsLayer

