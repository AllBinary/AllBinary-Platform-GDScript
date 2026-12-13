# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.modules.event.user
class_name UserEmailEventListenerModule
extends JObject

const jinterfaces_UserEmailEventListenerModule = " UserEmailEventListenerInterface "
const jclassname_UserEmailEventListenerModule = "org.allbinary.logic.communication.smtp.event.modules.event.user.UserEmailEventListenerModule"
var logUtil = null
var userInterface = null

func jfields_UserEmailEventListenerModule():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_UserEmailEventListenerModule_1(userInterface):
    super.jinit_JObject_0()
    self.jfields_UserEmailEventListenerModule()
    self.userInterface = userInterface
    return self

func onEmailSendFailure_1(emailEvent):
    var to = self.userInterface.getSecondaryEmail_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var email = BasicEmail.new().jinit_BasicEmail_2(emailEvent.getEmailInfo_0(), to)
    if JThrowable.any_pending and JThrowable.pending != null: return
    EmailQueueFactory.getInstance_0().offer_1(email.getEmail_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEmailSendRequest_1(emailEvent):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3((J.jstrs("Add Email To Que For Sending: ") + J.jstrs(J.d_toString_0(emailEvent))), self, "onEmailSendRequest")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var to = self.userInterface.getMainEmail_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var email = BasicEmail.new().jinit_BasicEmail_2(emailEvent.getEmailInfo_0(), to)
    if JThrowable.any_pending and JThrowable.pending != null: return
    EmailQueueFactory.getInstance_0().offer_1(email.getEmail_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

