# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp
class_name Email
extends JObject

const jinterfaces_Email = " EmailInterface "
const jclassname_Email = "org.allbinary.logic.communication.smtp.Email"
var logUtil = null
var commonStrings = null
var msg = null
var properties = null
var bs = null
var isDebug = false
static var DEBUG = "mail.debug"
static func jget_DEBUG():
    return DEBUG
static func jset_DEBUG(value):
    DEBUG = value
    return value
static var SMTP_HOST = "mail.smtp.host"
static func jget_SMTP_HOST():
    return SMTP_HOST
static func jset_SMTP_HOST(value):
    SMTP_HOST = value
    return value
static var SMTP_PORT = "mail.smtp.port"
static func jget_SMTP_PORT():
    return SMTP_PORT
static func jset_SMTP_PORT(value):
    SMTP_PORT = value
    return value
static var SMTP_USER = "mail.smtp.user"
static func jget_SMTP_USER():
    return SMTP_USER
static func jset_SMTP_USER(value):
    SMTP_USER = value
    return value
static var SMTP_RETURN_ADDRESS = "mail.from"
static func jget_SMTP_RETURN_ADDRESS():
    return SMTP_RETURN_ADDRESS
static func jset_SMTP_RETURN_ADDRESS(value):
    SMTP_RETURN_ADDRESS = value
    return value
static var SMTP_LOCAL_HOST = "mail.smtp.localhost"
static func jget_SMTP_LOCAL_HOST():
    return SMTP_LOCAL_HOST
static func jset_SMTP_LOCAL_HOST(value):
    SMTP_LOCAL_HOST = value
    return value

func jfields_Email():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_Email_7(from, to, subject, server, textBody, htmlAttachment, contentBase):
    super.jinit_JObject_0()
    self.jfields_Email()
    self.isDebug = false
    init_7(from, to, subject, server, textBody, htmlAttachment, contentBase)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Email_8(from, to, subject, server, textBody, htmlAttachment, contentBase, isDebug):
    super.jinit_JObject_0()
    self.jfields_Email()
    self.isDebug = isDebug
    init_7(from, to, subject, server, textBody, htmlAttachment, contentBase)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_7(from, to, subject, server, textBody, htmlAttachment, contentBase):
    while true:
        var stringValidationUtil = StringValidationUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var mimeBodyParts = J.jnewarray((2 if (not stringValidationUtil.isEmpty_1(htmlAttachment)) else 1), null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        mimeBodyParts[0] = MimeBodyPart.new().jinit_MimeBodyPart_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        mimeBodyParts[0].setText_1(textBody)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isEmpty_1(htmlAttachment)):
            var internetHeaders = InternetHeaders.new().jinit_InternetHeaders_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            internetHeaders.addHeader_2("Content-Type", "text/html")
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not stringValidationUtil.isEmpty_1(contentBase)):
                internetHeaders.addHeader_2("Content-Base", contentBase)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            mimeBodyParts[1] = MimeBodyPart.new().jinit_MimeBodyPart_2(internetHeaders, J.s_getBytes_0(htmlAttachment))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        init_8(server, null, [InternetAddress.new().jinit_InternetAddress_1(from)], [InternetAddress.new().jinit_InternetAddress_1(to)], null, null, subject, mimeBodyParts)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "emailConstructor", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_8(server, authenticator, addresses_from, addresses_to, addresses_cc, addresses_bcc, subject, mimeBodyParts):
    self.properties = Properties.new().jinit_Properties_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.properties.put_2(Email.SMTP_HOST, server)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var hostName = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: break
        if StringValidationUtil.getInstance_0().isEmpty_1(hostName):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
                self.logUtil.putF_3("Unable to get HostName so using fake", self, "init()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.properties.put_2(Email.SMTP_LOCAL_HOST, "FakeHostName")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
            self.logUtil.put_4("Continuing on Exception: Unable to get HostName", self, "init()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.properties.put_2(Email.SMTP_LOCAL_HOST, "FakeHostName")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.isDebug:
        self.properties.put_2(Email.DEBUG, "true")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var session = Session.getInstance_2(self.properties, authenticator)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.isDebug:
        session.setDebug_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.bs = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var printStream = PrintStream.new().jinit_PrintStream_1(self.bs)
        if JThrowable.any_pending and JThrowable.pending != null: return
        session.setDebugOut_1(printStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.msg = MimeMessage.new().jinit_MimeMessage_1(session)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.msg.addFrom_1(addresses_from)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.msg.setRecipients_2(Message.RecipientType.jget_TO(), addresses_to)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.msg.setRecipients_2(Message.RecipientType.jget_CC(), addresses_cc)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.msg.setRecipients_2(Message.RecipientType.jget_BCC(), addresses_bcc)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.msg.setSubject_1(subject)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var mimeMultipart = MimeMultipart.new().jinit_MimeMultipart_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var i = 0
        while (i < J.jlen(mimeBodyParts)):
            mimeMultipart.addBodyPart_1(mimeBodyParts[i])
            if JThrowable.any_pending and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.msg.setContent_1(mimeMultipart)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getMimeMessage_0():
    return self.msg

func getDebugInfo_0():
    if self.isDebug:
        return (J.jstrs("More Logging Before This To Standard Out: ") + J.jstr(J.jnewstring(J.d_toString_0(self.bs))))
    else:
        return "Debugging Is Off"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func log_0():
    return (J.jstrs("\nHashMap: ") + J.jstrs(J.d_toString_0(toHashMap_0())))

func toHashMap_0():
    while true:
        var hashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashMap.put_2(EmailData.SERVER, self.properties.get_1(Email.SMTP_HOST))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addresses = self.msg.getFrom_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (addresses != null):
            if true:
                var index = 0
                while (index < J.jlen(addresses)):
                    hashMap.put_2(EmailData.FROM, J.d_toString_0(addresses[index]))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        addresses = self.msg.getRecipients_1(Message.RecipientType.jget_TO())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (addresses != null):
            if true:
                var index = 0
                while (index < J.jlen(addresses)):
                    hashMap.put_2(EmailData.TO, J.d_toString_0(addresses[index]))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        addresses = self.msg.getRecipients_1(Message.RecipientType.jget_CC())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (addresses != null):
            if true:
                var index = 0
                while (index < J.jlen(addresses)):
                    hashMap.put_2(EmailData.CC, J.d_toString_0(addresses[index]))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        addresses = self.msg.getRecipients_1(Message.RecipientType.jget_BCC())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (addresses != null):
            if true:
                var index = 0
                while (index < J.jlen(addresses)):
                    hashMap.put_2(EmailData.BCC, J.d_toString_0(addresses[index]))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashMap.put_2(EmailData.SUBJECT, self.msg.getSubject_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var mimeMultipart = self.msg.getContent_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (mimeMultipart != null):
            if true:
                var index = 0
                while (index < mimeMultipart.getCount_0()):
                    var content = mimeMultipart.getBodyPart_1(index).getContent_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    hashMap.put_2(EmailData.CONTENT, content)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return hashMap
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toHashMap()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toXmlNode_1(document):
    var node = ModDomHelper.createNameValueNodes_3(document, EmailData.NAME, toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func toXmlDoc_0():
    JThrowable.jraise(Exception.new().jinit_Exception_1(CommonStrings.getInstance_0().NOT_IMPLEMENTED))
    return J.jnil()

