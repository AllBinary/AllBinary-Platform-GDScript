# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name TouchButtonsListBuilder
extends BaseTouchInput

const jinterfaces_TouchButtonsListBuilder = " "
const jclassname_TouchButtonsListBuilder = "org.allbinary.input.motion.button.TouchButtonsListBuilder"
var baseTouchInputList = null

func jfields_TouchButtonsListBuilder():
    self.baseTouchInputList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_TouchButtonsListBuilder_0():
    super.jinit_BaseTouchInput_0()
    self.jfields_TouchButtonsListBuilder()
    return self

func addList_1(list):
    var size = self.baseTouchInputList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var baseTouchInput = null
    if true:
        var index = 0
        while (index < size):
            baseTouchInput = self.baseTouchInputList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            list.addAllList_1(baseTouchInput.getList_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func add_1(baseTouchInput):
    self.baseTouchInputList.add_1(baseTouchInput)
    if JThrowable.any_pending and JThrowable.pending != null: return

