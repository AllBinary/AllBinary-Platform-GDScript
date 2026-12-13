# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp
class_name AbEmail
extends JObject

const jinterfaces_AbEmail = " EmailInterface "
const jclassname_AbEmail = "org.allbinary.logic.communication.smtp.AbEmail"
var email = null

func jfields_AbEmail():
    return self

func jinit_AbEmail_7(server, from, to, subject, textBody, htmlAttachment, contentBase):
    super.jinit_JObject_0()
    self.jfields_AbEmail()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
        self.email = Email.new().jinit_Email_8(from, to, subject, server, textBody, htmlAttachment, contentBase, true)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.email = Email.new().jinit_Email_7(from, to, subject, server, textBody, htmlAttachment, contentBase)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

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

func getEmail_0():
    return self.email

func toXmlDoc_0():
    return self.email.toXmlDoc_0()

