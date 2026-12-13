# Generated Code Do Not Modify
# package org.allbinary.logic.util.queue
class_name BasicQueue
extends JObject

const jinterfaces_BasicQueue = " "
const jclassname_BasicQueue = "org.allbinary.logic.util.queue.BasicQueue"
var queueVector = null

func jfields_BasicQueue():
    self.queueVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_BasicQueue_0():
    super.jinit_JObject_0()
    self.jfields_BasicQueue()
    pass
    return self

func offer_1(anyType):
    self.queueVector.add_1(anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func remove_1(anyType):
    self.queueVector.remove_1(anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeLast_0():
    var anyType = self.queueVector.get_1((((int(self.queueVector.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.queueVector.remove_1(anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return anyType

