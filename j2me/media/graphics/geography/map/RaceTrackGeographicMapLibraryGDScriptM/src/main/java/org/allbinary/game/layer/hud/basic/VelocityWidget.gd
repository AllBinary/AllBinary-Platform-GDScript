# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic
class_name VelocityWidget
extends BasicHud

const jinterfaces_VelocityWidget = " "
const jclassname_VelocityWidget = "org.allbinary.game.layer.hud.basic.VelocityWidget"
var KILOMETERS_PER_HOUR_STR_pVelocityWidget = null
var totalChars_pVelocityWidget = 0
var velocity_pVelocityWidget = 0
var maxVelocity_pVelocityWidget = 0
var string_pVelocityWidget = null
var totalDigits_pVelocityWidget = 1
var powerOfTenVelocity_pVelocityWidget = 0
var primitiveLongUtil_pVelocityWidget = null
var offset_pVelocityWidget = 0
var offset2_pVelocityWidget = 0

func jfields_VelocityWidget():
    self.KILOMETERS_PER_HOUR_STR_pVelocityWidget = [32, 107, 109, 47, 104]
    self.totalChars_pVelocityWidget = J.jlen(self.KILOMETERS_PER_HOUR_STR_pVelocityWidget)
    self.string_pVelocityWidget = PrimitiveLongSingleton.getInstance_0().ZERO
    return self

func jinit_VelocityWidget_4(powerOfTenVelocity, location, direction, basicColor):
    super.jinit_BasicHud_4(location, direction, 2, basicColor)
    self.jfields_VelocityWidget()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.powerOfTenVelocity_pVelocityWidget = powerOfTenVelocity
    self.maxVelocity_pVelocityWidget = powerOfTenVelocity
    self.velocity_pVelocityWidget = 0
    self.primitiveLongUtil_pVelocityWidget = PrimitiveLongUtil.createPowerOfTen_1(powerOfTenVelocity)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.updateMaxHeight = 14
    return self

func updateMeasurement_1(graphics):
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.updateMaxWidth = (((int(font.getSize_0() * ((((int((((int(5 + MathUtil.getInstance_0().getTotalDigits_1(self.powerOfTenVelocity_pVelocityWidget)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.updateMeasurement_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.offset_pVelocityWidget = (((int(MyFontProcessor.defaultStringWidth_2(font, self.primitiveLongUtil_pVelocityWidget.getMaxDigits_0()) + MyFontProcessor.defaultStringWidth_2(font, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.offset2_pVelocityWidget = (((int((((int(self.offset_pVelocityWidget - MyFontProcessor.defaultStringWidth_2(font, self.totalDigits_pVelocityWidget)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - MyFontProcessor.defaultStringWidth_2(font, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return

func get_0():
    return self.velocity_pVelocityWidget

func add_1(value):
    set_1((((int(self.velocity_pVelocityWidget + value) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func set_1(value):
    var lastVelocity = self.velocity_pVelocityWidget
    self.velocity_pVelocityWidget = value
    if (self.velocity_pVelocityWidget > self.maxVelocity_pVelocityWidget):
        self.velocity_pVelocityWidget = 0
    if (lastVelocity != self.velocity_pVelocityWidget):
        self.string_pVelocityWidget = self.primitiveLongUtil_pVelocityWidget.getCharArray_1((((int(self.velocity_pVelocityWidget * 18) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        if OpenGLFeatureUtil.getInstance_0().isAnyThreed_0():
            self.totalDigits_pVelocityWidget = (((int(self.primitiveLongUtil_pVelocityWidget.getCurrentTotalDigits_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            self.totalDigits_pVelocityWidget = self.primitiveLongUtil_pVelocityWidget.getCurrentTotalDigits_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.myFontProcessor = self.updateMyFontProcessor
    if JThrowable.any_pending and JThrowable.pending != null: return

func reduce_1(value):
    set_1((((int(self.velocity_pVelocityWidget - value) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paintDXY_9(graphics, self.string_pVelocityWidget, 0, self.totalDigits_pVelocityWidget, self.KILOMETERS_PER_HOUR_STR_pVelocityWidget, 0, self.totalChars_pVelocityWidget, self.offset2_pVelocityWidget, self.offset_pVelocityWidget)
    if JThrowable.any_pending and JThrowable.pending != null: return

