# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event
class_name EmailEvent
extends EventObject

const jinterfaces_EmailEvent = " "
const jclassname_EmailEvent = "org.allbinary.logic.communication.smtp.event.EmailEvent"
var emailInfo = null
var userEmailEventNameData = null
var attempts = 0

func jfields_EmailEvent():
    return self

func jinit_EmailEvent_4(emailEventHandler, userEmailEventNameData, emailInfo, attempts):
    super.jinit_EventObject_1(emailEventHandler)
    self.jfields_EmailEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userEmailEventNameData = userEmailEventNameData
    self.emailInfo = emailInfo
    return self

func getEmailInfo_0():
    return self.emailInfo

func getAttempts_0():
    return self.attempts

func setAttempts_1(attempts):
    self.attempts = attempts

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("EmailEvent Log: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Event Name: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(self.userEmailEventNameData))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(getEmailInfo_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\nNumber of Attempts: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getAttempts_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

