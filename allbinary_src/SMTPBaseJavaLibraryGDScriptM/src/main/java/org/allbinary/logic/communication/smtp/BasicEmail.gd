# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp
class_name BasicEmail
extends JObject

const jinterfaces_BasicEmail = " EmailInterface "
const jclassname_BasicEmail = "org.allbinary.logic.communication.smtp.BasicEmail"
var email = null

func jfields_BasicEmail():
    return self

func jinit_BasicEmail_2(emailInfo, to):
    super.jinit_JObject_0()
    self.jfields_BasicEmail()
    var basicEmailInfo = emailInfo.getBasicEmailInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.email = AbEmail.new().jinit_AbEmail_7(basicEmailInfo.getEmailServerConfigurationInterface_0().getSmtpServer_0(), basicEmailInfo.getEmailServerConfigurationInterface_0().getAccountName_0(), to, basicEmailInfo.getSubject_0(), basicEmailInfo.getTextBody_0(), emailInfo.getHtmlAttachment_0(), emailInfo.getContentBase_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getEmail_0():
    return self.email.getEmail_0()

func getMimeMessage_0():
    return self.email.getMimeMessage_0()

func getDebugInfo_0():
    return self.email.getDebugInfo_0()

func log_0():
    return self.email.log_0()

func toHashMap_0():
    return self.email.toHashMap_0()

func toXmlNode_1(document):
    return self.email.toXmlNode_1(document)

func toXmlDoc_0():
    return self.email.toXmlDoc_0()

