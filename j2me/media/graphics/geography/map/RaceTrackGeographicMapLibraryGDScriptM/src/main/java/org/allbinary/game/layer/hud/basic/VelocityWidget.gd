# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic
class_name VelocityWidget
extends BasicHud

const jinterfaces_VelocityWidget = " "
const jclassname_VelocityWidget = "org.allbinary.game.layer.hud.basic.VelocityWidget"
var KILOMETERS_PER_HOUR_STR = null
var totalChars = 0
var velocity = 0
var maxVelocity = 0
var string = null
var totalDigits = 1
var powerOfTenVelocity = 0
var primitiveLongUtil = null
var offset = 0
var offset2 = 0

func jfields_VelocityWidget():
    self.KILOMETERS_PER_HOUR_STR = [32, 107, 109, 47, 104]
    self.totalChars = J.jlen(self.KILOMETERS_PER_HOUR_STR)
    self.string = PrimitiveLongSingleton.getInstance_0().ZERO
    return self

func jinit_VelocityWidget_4(powerOfTenVelocity, location, direction, basicColor):
    super.jinit_BasicHud_4(location, direction, 2, basicColor)
    self.jfields_VelocityWidget()
    if JThrowable.pending != null: return self
    self.powerOfTenVelocity = powerOfTenVelocity
    self.maxVelocity = powerOfTenVelocity
    self.velocity = 0
    self.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen_1(powerOfTenVelocity)
    if JThrowable.pending != null: return self
    self.updateMaxHeight = 14
    return self

func updateMeasurement_1(graphics):
    var font = graphics.getFont_0()
    if JThrowable.pending != null: return
    self.updateMaxWidth = J.jint(font.getSize_0() * (J.jint(J.jint(5 + MathUtil.getInstance_0().getTotalDigits_1(self.powerOfTenVelocity)) + 1)))
    if JThrowable.pending != null: return
    super.updateMeasurement_1(graphics)
    if JThrowable.pending != null: return
    self.offset = J.jint(MyFontProcessor.defaultStringWidth_2(font, self.primitiveLongUtil.getMaxDigits_0()) + MyFontProcessor.defaultStringWidth_2(font, 2))
    if JThrowable.pending != null: return
    self.offset2 = J.jint(J.jint(self.offset - MyFontProcessor.defaultStringWidth_2(font, self.totalDigits)) - MyFontProcessor.defaultStringWidth_2(font, 2))
    if JThrowable.pending != null: return

func get_0():
    return self.velocity

func add_1(value):
    set_1(J.jint(self.velocity + value))
    if JThrowable.pending != null: return

func set_1(value):
    var lastVelocity = self.velocity
    self.velocity = value
    if (self.velocity > self.maxVelocity):
        self.velocity = 0
    if (lastVelocity != self.velocity):
        self.string = self.primitiveLongUtil.getCharArray_1(J.jint(self.velocity * 18))
        if JThrowable.pending != null: return
        if OpenGLFeatureUtil.getInstance_0().isAnyThreed_0():
            self.totalDigits = J.jint(self.primitiveLongUtil.getCurrentTotalDigits_0() + 1)
            if JThrowable.pending != null: return
        else:
            self.totalDigits = self.primitiveLongUtil.getCurrentTotalDigits_0()
            if JThrowable.pending != null: return
        if JThrowable.pending != null: return
        self.myFontProcessor = self.updateMyFontProcessor
    if JThrowable.pending != null: return

func reduce_1(value):
    set_1(J.jint(self.velocity - value))
    if JThrowable.pending != null: return

func paint_1(graphics):
    super.paintDXY_9(graphics, self.string, 0, self.totalDigits, self.KILOMETERS_PER_HOUR_STR, 0, self.totalChars, self.offset2, self.offset)
    if JThrowable.pending != null: return

