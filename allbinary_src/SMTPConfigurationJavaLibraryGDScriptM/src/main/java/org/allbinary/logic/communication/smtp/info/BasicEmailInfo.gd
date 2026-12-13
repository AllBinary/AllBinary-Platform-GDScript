# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info
class_name BasicEmailInfo
extends JObject

const jinterfaces_BasicEmailInfo = " "
const jclassname_BasicEmailInfo = "org.allbinary.logic.communication.smtp.info.BasicEmailInfo"
var logUtil = null
var subject = null
var textBody = null
var emailServerConfigurationInterface = null

func jfields_BasicEmailInfo():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicEmailInfo_2(subject, textBody):
    super.jinit_JObject_0()
    self.jfields_BasicEmailInfo()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(commonStrings.START, self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.subject = subject
    self.textBody = textBody
    return self

func getSubject_0():
    return self.subject

func getTextBody_0():
    return self.textBody

func getEmailServerConfigurationInterface_0():
    return self.emailServerConfigurationInterface

func setEmailServerConfigurationInterface_1(emailServerConfigurationInterface):
    self.emailServerConfigurationInterface = emailServerConfigurationInterface

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(getEmailServerConfigurationInterface_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Subject: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getSubject_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\nText Body: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getTextBody_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func init_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

