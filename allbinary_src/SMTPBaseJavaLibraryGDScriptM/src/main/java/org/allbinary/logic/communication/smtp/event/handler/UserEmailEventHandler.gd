# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.handler
class_name UserEmailEventHandler
extends JObject

const jinterfaces_UserEmailEventHandler = " "
const jclassname_UserEmailEventHandler = "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler"
var emailVector = null
var emailInfo = null
var userEmailEventNameData = null

func jfields_UserEmailEventHandler():
    return self

func jinit_UserEmailEventHandler_0():
    super.jinit_JObject_0()
    self.jfields_UserEmailEventHandler()
    self.emailVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func receiveEmailInfo_2(userEmailEventNameData, emailInfo):
    self.userEmailEventNameData = userEmailEventNameData
    self.emailInfo = emailInfo
    fireEmailEvent_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func addListener_1_BasicArrayList(vector):
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var userEmailEventListenerInterface = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            addListener_1_UserEmailEventListenerInterface(userEmailEventListenerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addListener_1_UserEmailEventListenerInterface(emailEventListenerInterface):
    self.emailVector.add_1(emailEventListenerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeListener_1(emailEventListenerInterface):
    self.emailVector.remove_1(emailEventListenerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fireEmailEvent_0():
    var emailEvent = EmailEvent.new().jinit_EmailEvent_4(self, self.userEmailEventNameData, self.emailInfo, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = self.emailVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var emailEventListenerInterface = self.emailVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            emailEventListenerInterface.onEmailSendRequest_1(emailEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

