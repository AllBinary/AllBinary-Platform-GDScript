# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
class_name TestInputAutomationActionWorker
extends AbstractInputAutomationWorker

const jinterfaces_TestInputAutomationActionWorker = " "
const jclassname_TestInputAutomationActionWorker = "org.allbinary.input.automation.module.TestInputAutomationActionWorker"
var logUtil = null
var sleep = 0

func jfields_TestInputAutomationActionWorker():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TestInputAutomationActionWorker_4(sleep, inputAutomationActionInterface, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface):
    super.jinit_AbstractInputAutomationWorker_1(inputAutomationActionInterface)
    self.jfields_TestInputAutomationActionWorker()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3("BasicTestAttackWorder", self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.sleep = sleep
    return self

func processBetweenWorkers_0():
    JThread.sleep_1(2000)
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_0():
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var hashtable = InputRobotFactory.getInstance_0().get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var set = hashtable.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var inputTypeNameArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(inputTypeNameArray)
    if true:
        var index = 0
        while (index < size):
            var inputTypeNameString = inputTypeNameArray[index]
            var robot = hashtable.get_1(inputTypeNameString)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (self.sleep > 0):
                JThread.sleep_1(self.sleep)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

