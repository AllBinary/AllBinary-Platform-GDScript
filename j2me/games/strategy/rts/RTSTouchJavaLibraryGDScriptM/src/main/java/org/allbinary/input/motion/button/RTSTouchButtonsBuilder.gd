# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name RTSTouchButtonsBuilder
extends BaseTouchInput

const jinterfaces_RTSTouchButtonsBuilder = " "
const jclassname_RTSTouchButtonsBuilder = "org.allbinary.input.motion.button.RTSTouchButtonsBuilder"
var logUtil = null

func jfields_RTSTouchButtonsBuilder():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_RTSTouchButtonsBuilder_0():
    super.jinit_BaseTouchInput_0()
    self.jfields_RTSTouchButtonsBuilder()
    return self

func getList_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.addAllList_1(BasicTouchButtonsBuilder.new().jinit_BasicTouchButtonsBuilder_0().getList_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.addAllList_1(BuildingScrollTouchButtonsBuilder.new().jinit_BuildingScrollTouchButtonsBuilder_0().getList_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        list.addAllList_1(UpgradeDowngradeTouchButtonsBuilder.new().jinit_UpgradeDowngradeTouchButtonsBuilder_0().getList_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return list
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

