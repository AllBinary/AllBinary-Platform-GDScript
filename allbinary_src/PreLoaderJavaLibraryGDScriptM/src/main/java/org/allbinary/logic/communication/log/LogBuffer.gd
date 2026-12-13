# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name LogBuffer
extends JObject

const jinterfaces_LogBuffer = " "
const jclassname_LogBuffer = "org.allbinary.logic.communication.log.LogBuffer"
var logUtil = null
var logEntryVector = null

func jfields_LogBuffer():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_LogBuffer_0():
    super.jinit_JObject_0()
    self.jfields_LogBuffer()
    self.logEntryVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func add_1(log):
    self.logEntryVector.add_1(log)
    if JThrowable.any_pending and JThrowable.pending != null: return

func logAll_0():
    var size = self.logEntryVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var log = self.logEntryVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putL_1(log)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

