# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.queue
class_name BasicEmailQueue
extends BasicQueue

const jinterfaces_BasicEmailQueue = " EmailQueueInterface "
const jclassname_BasicEmailQueue = "org.allbinary.logic.communication.smtp.queue.BasicEmailQueue"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_BasicEmailQueue()
    return instance
static func jset_instance(value):
    jclinit_BasicEmailQueue()
    instance = value
    return value
static var basicEmailQueue = null
static func jget_basicEmailQueue():
    jclinit_BasicEmailQueue()
    return basicEmailQueue
static func jset_basicEmailQueue(value):
    jclinit_BasicEmailQueue()
    basicEmailQueue = value
    return value

static var jclinitstate_BasicEmailQueue = false
static func jclinit_BasicEmailQueue():
    if jclinitstate_BasicEmailQueue:
        return
    jclinitstate_BasicEmailQueue = true
    instance = BasicEmailQueue.new().jinit_BasicEmailQueue_0()

func jfields_BasicEmailQueue():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicEmailQueue_0():
    jclinit_BasicEmailQueue()
    super.jinit_BasicQueue_0()
    self.jfields_BasicEmailQueue()
    pass
    return self

static func getInstance_0():
    jclinit_BasicEmailQueue()
    if (BasicEmailQueue.basicEmailQueue == null):
        BasicEmailQueue.basicEmailQueue = BasicEmailQueue.new().jinit_BasicEmailQueue_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return BasicEmailQueue.basicEmailQueue

func offer_1(emailInterface):
    offer_1(emailInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    post_1(emailInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func remove_1(emailInterface):
    remove_1(emailInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_0():
    return J.jnil()

func post_1(emailInterface):
    if send_1(emailInterface):
        remove_1(emailInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        processAllUnsent_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processAllUnsent_0():
    var size = self.queueVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var emailInterface = self.queueVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if send_1(emailInterface):
                remove_1(emailInterface)
                if JThrowable.any_pending and JThrowable.pending != null: return
                processAllUnsent_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func send_1(emailInterface):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
            self.logUtil.putF_3((J.jstrs("Sending: ") + J.jstr(emailInterface.log_0())), self, "send")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        Transport.send_1(emailInterface.getMimeMessage_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
            self.logUtil.putF_3((J.jstrs("Email Send Debug: ") + J.jstr(emailInterface.getDebugInfo_0())), self, "send")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
            self.logUtil.put_4((J.jstrs("Failed Email Send Debug: ") + J.jstr(emailInterface.getDebugInfo_0())), self, "send", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

