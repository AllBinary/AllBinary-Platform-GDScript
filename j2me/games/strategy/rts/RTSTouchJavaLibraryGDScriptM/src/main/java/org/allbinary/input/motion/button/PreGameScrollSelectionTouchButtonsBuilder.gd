# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name PreGameScrollSelectionTouchButtonsBuilder
extends BaseTouchInput

const jinterfaces_PreGameScrollSelectionTouchButtonsBuilder = " "
const jclassname_PreGameScrollSelectionTouchButtonsBuilder = "org.allbinary.input.motion.button.PreGameScrollSelectionTouchButtonsBuilder"
var logUtil = null

func jfields_PreGameScrollSelectionTouchButtonsBuilder():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PreGameScrollSelectionTouchButtonsBuilder_0():
    super.jinit_BaseTouchInput_0()
    self.jfields_PreGameScrollSelectionTouchButtonsBuilder()
    return self

func getList_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.GET_LIST)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var touchButtonLocationHelper = TouchButtonLocationHelper.new().jinit_TouchButtonLocationHelper_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var commonButtons = CommonButtons.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory.new().jinit_BasicTouchButtonCellPositionFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LEFT = TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().LEFT, TouchButtonStrafeLeftResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var RIGHT = TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().RIGHT, TouchButtonStrafeRightResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var START = TouchButton.createButton_6(BasicTouchInputFactory.getInstance_0().SPECIAL_BUTTON_FIVE, TouchButtonStartResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(LEFT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(RIGHT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.add_1(START)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return list
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.GET_LIST, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

