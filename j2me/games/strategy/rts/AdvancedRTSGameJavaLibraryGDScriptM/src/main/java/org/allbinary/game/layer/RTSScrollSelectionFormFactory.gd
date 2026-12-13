# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSScrollSelectionFormFactory
extends JObject

const jinterfaces_RTSScrollSelectionFormFactory = " "
const jclassname_RTSScrollSelectionFormFactory = "org.allbinary.game.layer.RTSScrollSelectionFormFactory"

func jfields_RTSScrollSelectionFormFactory():
    return self

func jinit_RTSScrollSelectionFormFactory_0():
    super.jinit_JObject_0()
    self.jfields_RTSScrollSelectionFormFactory()
    return self

static func getInstance_2(formLabel, items):
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var touchButtonLocationHelper = TouchButtonLocationHelper.new().jinit_TouchButtonLocationHelper_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var menuX = (((int(CommonButtons.getInstance_0().STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var width = (((int(displayInfo.getLastWidth_0() - ((((int(menuX * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var menuRectangle = Rectangle.new().jinit_Rectangle_3(PointFactory.getInstance_0().createXY_2(menuX, 16), width, CommonButtons.getInstance_0().STANDARD_BUTTON_SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return MultipleScrollSelectionHorizontalForm.createForm_7(formLabel, items, menuRectangle, FormTypeFactory.getInstance_0().HORIZONTAL_FORM, 0, basicColorFactory.BLACK, basicColorFactory.WHITE)

