# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayerHudPaintable
extends SelectionHudPaintable

const jinterfaces_RTSLayerHudPaintable = " UpdateMyFontInterface "
const jclassname_RTSLayerHudPaintable = "org.allbinary.game.layer.RTSLayerHudPaintable"
var weaponProperties_pRTSLayerHudPaintable = null
var rtsLayer_pRTSLayerHudPaintable = null
var costY = 0
var costY1 = 0
var fontHeight_pRTSLayerHudPaintable = 0
static var instance = null
static func jget_instance():
    jclinit_RTSLayerHudPaintable()
    return instance
static func jset_instance(value):
    jclinit_RTSLayerHudPaintable()
    instance = value
    return value

static var jclinitstate_RTSLayerHudPaintable = false
static func jclinit_RTSLayerHudPaintable():
    if jclinitstate_RTSLayerHudPaintable:
        return
    jclinitstate_RTSLayerHudPaintable = true
    instance = RTSLayerHudPaintable.new().jinit_RTSLayerHudPaintable_0()

func jfields_RTSLayerHudPaintable():
    self.weaponProperties_pRTSLayerHudPaintable = StringUtil.getInstance_0().getArrayInstance_0()
    self.rtsLayer_pRTSLayerHudPaintable = CollidableDestroyableDamageableLayer.getNullInstance_0()
    return self

static func getInstance_0():
    jclinit_RTSLayerHudPaintable()
    return RTSLayerHudPaintable.instance

func jinit_RTSLayerHudPaintable_0():
    jclinit_RTSLayerHudPaintable()
    super.jinit_SelectionHudPaintable_0()
    self.jfields_RTSLayerHudPaintable()
    pass
    return self

func updateMeasurement_1(graphics):
    super.updateMeasurement_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fontHeight_pRTSLayerHudPaintable = font.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.costY1 = ((self.y + ((((int(((((int(J.jlen(self.weaponProperties_pRTSLayerHudPaintable) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.fontHeight_pRTSLayerHudPaintable) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if (not AndroidUtil.isAndroid_0()):
        self.costY = self.costY1
    else:
        self.costY = ((self.y + ((((int(((((int(J.jlen(self.weaponProperties_pRTSLayerHudPaintable) + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.fontHeight_pRTSLayerHudPaintable) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSelectionInfo_0():
    setName_1(getRtsLayer_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var partInterface = getRtsLayer_0().getPartInterfaceArray_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.weaponProperties_pRTSLayerHudPaintable = partInterface.getWeaponProperties_0().toStringArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor = self.updateMyFontProcessor

func paint_1(graphics):
    super.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(self.weaponProperties_pRTSLayerHudPaintable)
    if true:
        var index = 0
        while (index < size):
            graphics.drawString_4(self.weaponProperties_pRTSLayerHudPaintable[index], self.textX, (self.y + ((((int(((((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.fontHeight_pRTSLayerHudPaintable) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), 0)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRtsLayer_1(rtsLayer):
    self.rtsLayer_pRTSLayerHudPaintable = rtsLayer

func getRtsLayer_0():
    return self.rtsLayer_pRTSLayerHudPaintable

