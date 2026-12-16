# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name SelectionHudPaintable
extends InitUpdatePaintable

const jinterfaces_SelectionHudPaintable = " UpdateMyFontInterface "
const jclassname_SelectionHudPaintable = "org.allbinary.game.layer.SelectionHudPaintable"
var y = 0
var primitiveLongUtil_pSelectionHudPaintable = null
var updateMyFontProcessor = null
var myFontProcessor = null
var x_pSelectionHudPaintable = 0
var textX = 0
var imageX = 0
var basicColor_pSelectionHudPaintable = null
var color_pSelectionHudPaintable = 0
var width_pSelectionHudPaintable = 0
var height_pSelectionHudPaintable = 0
var name_pSelectionHudPaintable = null
var animationInterface_pSelectionHudPaintable = null
var backgroundColor_pSelectionHudPaintable = 0

func jfields_SelectionHudPaintable():
    self.y = (((int(CommonButtons.getInstance_0().STANDARD_BUTTON_SIZE + 17) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.updateMyFontProcessor = UpdateMyFontProcessor.new().jinit_UpdateMyFontProcessor_1(self)
    self.myFontProcessor = self.updateMyFontProcessor
    self.basicColor_pSelectionHudPaintable = BasicColorFactory.getInstance_0().BLACK
    self.name_pSelectionHudPaintable = StringUtil.getInstance_0().EMPTY_STRING
    self.animationInterface_pSelectionHudPaintable = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    self.backgroundColor_pSelectionHudPaintable = J.d_intValue_0(BasicColorFactory.getInstance_0().GREY)
    return self

func jinit_SelectionHudPaintable_0():
    super.jinit_InitUpdatePaintable_0()
    self.jfields_SelectionHudPaintable()
    update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.primitiveLongUtil_pSelectionHudPaintable = PrimitiveLongUtil.createPowerOfTen_1(10000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateMeasurement_1(graphics):
    var commonButtons = CommonButtons.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setHeight_1((commonButtons.STANDARD_BUTTON_SIZE + font.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor = MyFontProcessor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    var commonButtons = CommonButtons.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var touchButtonLocationHelper = TouchButtonLocationHelper.new().jinit_TouchButtonLocationHelper_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var displayInfoSingleton = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.x_pSelectionHudPaintable = (((int(commonButtons.STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textX = (((int(getX_0() + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.width_pSelectionHudPaintable = (((int(displayInfoSingleton.getLastWidth_0() - (((int(getX_0() * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageX = (((int((((int(getWidth_0() + touchButtonLocationHelper.getColumnsRemainderHalf_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor = self.updateMyFontProcessor

func updateSelectionInfo_0():
    pass

func updateInfo_0():
    pass

func getPrimitiveLongUtil_0():
    return self.primitiveLongUtil_pSelectionHudPaintable

func setAnimationInterface_1(animationInterface):
    self.animationInterface_pSelectionHudPaintable = animationInterface

func getAnimationInterface_0():
    return self.animationInterface_pSelectionHudPaintable

func setName_1(name):
    self.name_pSelectionHudPaintable = name

func getName_0():
    return self.name_pSelectionHudPaintable

func setBasicColorP_1(basicColor):
    self.basicColor_pSelectionHudPaintable = basicColor
    setColor_1(basicColor.intValue_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getBasicColorP_0():
    return self.basicColor_pSelectionHudPaintable

func setColor_1(color):
    self.color_pSelectionHudPaintable = color

func getColor_0():
    return self.color_pSelectionHudPaintable

func getWidth_0():
    return self.width_pSelectionHudPaintable

func setHeight_1(height):
    self.height_pSelectionHudPaintable = height

func getHeight_0():
    return self.height_pSelectionHudPaintable

func getX_0():
    return self.x_pSelectionHudPaintable

func paint_1(graphics):
    self.myFontProcessor.process_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.setColor_1(self.backgroundColor_pSelectionHudPaintable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawRect_4(getX_0(), self.y, getWidth_0(), getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.setColor_1(getColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(getName_0(), self.textX, self.y, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

