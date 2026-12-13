# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp
class_name EmailsNotUsed
extends JObject

const jinterfaces_EmailsNotUsed = " DomNodeInterface "
const jclassname_EmailsNotUsed = "org.allbinary.logic.communication.smtp.EmailsNotUsed"
var logUtil = null
var commonStrings = null
var emailInfoVector = null

func jfields_EmailsNotUsed():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_EmailsNotUsed_0():
    super.jinit_JObject_0()
    self.jfields_EmailsNotUsed()
    self.emailInfoVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENT):
            self.logUtil.putF_3(self.commonStrings.START, self, "toXmlNode")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var node = document.createElement_1(EmailData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = self.emailInfoVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var email = self.emailInfoVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var emailNode = email.toXmlNode_1(document)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (emailNode != null):
                    node.appendChild_1(emailNode)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENT):
            self.logUtil.putF_3(self.commonStrings.END, self, "toXmlNode()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return node
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toXmlNode()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var error = "Error Processing Order.  Please contact us if error persists.<p/>"
        return BasicErrorNodeUtil.get_2(document, error)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

