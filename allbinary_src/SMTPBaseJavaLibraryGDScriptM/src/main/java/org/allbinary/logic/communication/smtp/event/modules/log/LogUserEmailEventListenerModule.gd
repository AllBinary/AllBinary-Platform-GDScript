# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event.modules.log
class_name LogUserEmailEventListenerModule
extends JObject

const jinterfaces_LogUserEmailEventListenerModule = " UserEmailEventListenerInterface "
const jclassname_LogUserEmailEventListenerModule = "org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule"
var logUtil = null

func jfields_LogUserEmailEventListenerModule():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_LogUserEmailEventListenerModule_0():
    super.jinit_JObject_0()
    self.jfields_LogUserEmailEventListenerModule()
    pass
    return self

func onEmailSendRequest_1(userEmailInfoEvent):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        var message = (J.jstrs("Logging EmailEvent - Temporary Listener for debugging.\n\n") + J.jstrs(J.d_toString_0(userEmailInfoEvent)))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(message, self, "onEmailSendRequest")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

