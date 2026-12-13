# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name UpgradeDowngradeTouchButtonsBuilder
extends BaseTouchInput

const jinterfaces_UpgradeDowngradeTouchButtonsBuilder = " "
const jclassname_UpgradeDowngradeTouchButtonsBuilder = "org.allbinary.input.motion.button.UpgradeDowngradeTouchButtonsBuilder"
var logUtil = null

func jfields_UpgradeDowngradeTouchButtonsBuilder():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_UpgradeDowngradeTouchButtonsBuilder_0():
    super.jinit_BaseTouchInput_0()
    self.jfields_UpgradeDowngradeTouchButtonsBuilder()
    return self

func getList_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var touchButtonLocationHelper = TouchButtonLocationHelper.new().jinit_TouchButtonLocationHelper_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var cellPositionFactory = CellPositionFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory.new().jinit_BasicTouchButtonCellPositionFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.jsame(basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, cellPositionFactory.NONE) and not J.jsame(basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, cellPositionFactory.NONE)):
            var commonButtons = CommonButtons.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var UP = TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().SPECIAL_BUTTON_TWO, TouchButtonUpgradeResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var DOWN = TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().SPECIAL_BUTTON_ONE, TouchButtonDowngradeResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            list.add_1(UP)
            if JThrowable.any_pending and JThrowable.pending != null: break
            list.add_1(DOWN)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return list
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

