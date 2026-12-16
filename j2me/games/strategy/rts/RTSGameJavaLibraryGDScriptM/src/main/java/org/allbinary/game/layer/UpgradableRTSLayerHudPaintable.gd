# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name UpgradableRTSLayerHudPaintable
extends SelectionHudPaintable

const jinterfaces_UpgradableRTSLayerHudPaintable = " "
const jclassname_UpgradableRTSLayerHudPaintable = "org.allbinary.game.layer.UpgradableRTSLayerHudPaintable"
var PERCENT_pUpgradableRTSLayerHudPaintable = "%"
var rtsLayer_pUpgradableRTSLayerHudPaintable = null
var costY = 0
var costY1 = 0
var percentCompleteX2_pUpgradableRTSLayerHudPaintable = 0
var rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable = null
var charHeight_pUpgradableRTSLayerHudPaintable = 0
var charWidth_pUpgradableRTSLayerHudPaintable = 0
var percentComplete_pUpgradableRTSLayerHudPaintable = 0
var percentCompleteX_pUpgradableRTSLayerHudPaintable = 0
var percentCompleteArray_pUpgradableRTSLayerHudPaintable = null
var currentTotalDigits_pUpgradableRTSLayerHudPaintable = 0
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
    self.rtsLayer_pUpgradableRTSLayerHudPaintable = CollidableDestroyableDamageableLayer.getNullInstance_0()
    self.percentCompleteArray_pUpgradableRTSLayerHudPaintable = CharArrayFactory.getInstance_0().getZeroCharArray_0()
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
    self.charHeight_pUpgradableRTSLayerHudPaintable = font.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.charWidth_pUpgradableRTSLayerHudPaintable = MyFontProcessor.defaultCharWidth_1(font)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    super.update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonButtons = CommonButtons.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.costY = ((self.y + commonButtons.STANDARD_BUTTON_SIZE))
    self.costY1 = (((self.y + commonButtons.STANDARD_BUTTON_SIZE) - self.charHeight_pUpgradableRTSLayerHudPaintable))
    self.percentCompleteX2_pUpgradableRTSLayerHudPaintable = ((self.imageX + commonButtons.STANDARD_BUTTON_SIZE) - self.charWidth_pUpgradableRTSLayerHudPaintable)
    var displayInfoSingleton = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (displayInfoSingleton.getLastWidth_0() > 320):
        self.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable = UpgradableWideRTSLayerPaintable.new().jinit_UpgradableWideRTSLayerPaintable_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable = RTSLayerCompositePaintable.new().jinit_RTSLayerCompositePaintable_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSelectionInfo_0():
    var rtsLayer = getRtsLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable.update_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setAnimationInterface_1(rtsLayer.getVerticleBuildAnimationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setName_1(rtsLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateInfo_0():
    var rtsLayer = getRtsLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.percentComplete_pUpgradableRTSLayerHudPaintable = rtsLayer.getPercentComplete_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.percentComplete_pUpgradableRTSLayerHudPaintable < 10):
        self.percentCompleteX_pUpgradableRTSLayerHudPaintable = 32
    elif (self.percentComplete_pUpgradableRTSLayerHudPaintable < 100):
        self.percentCompleteX_pUpgradableRTSLayerHudPaintable = 24
    else:
        self.percentCompleteX_pUpgradableRTSLayerHudPaintable = 16
    self.percentCompleteArray_pUpgradableRTSLayerHudPaintable = getPrimitiveLongUtil_0().getCharArray_1(self.percentComplete_pUpgradableRTSLayerHudPaintable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentTotalDigits_pUpgradableRTSLayerHudPaintable = getPrimitiveLongUtil_0().getCurrentTotalDigits_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawChars_6(self.percentCompleteArray_pUpgradableRTSLayerHudPaintable, 0, self.currentTotalDigits_pUpgradableRTSLayerHudPaintable, (self.imageX + self.percentCompleteX_pUpgradableRTSLayerHudPaintable), self.costY, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(self.PERCENT_pUpgradableRTSLayerHudPaintable, self.percentCompleteX2_pUpgradableRTSLayerHudPaintable, self.costY, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getAnimationInterface_0().paintXY_3(graphics, self.imageX, self.y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRtsLayer_1(rtsLayer):
    self.rtsLayer_pUpgradableRTSLayerHudPaintable = rtsLayer

func getRtsLayer_0():
    return self.rtsLayer_pUpgradableRTSLayerHudPaintable

