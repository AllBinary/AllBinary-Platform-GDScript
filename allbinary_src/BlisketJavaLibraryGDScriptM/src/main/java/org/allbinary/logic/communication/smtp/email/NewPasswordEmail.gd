# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.email
class_name NewPasswordEmail
extends JObject

const jinterfaces_NewPasswordEmail = " "
const jclassname_NewPasswordEmail = "org.allbinary.logic.communication.smtp.email.NewPasswordEmail"
var logUtil = null
var commonStrings = null
var abeClientInformation = null
var userInterface = null
var newPassword = null

func jfields_NewPasswordEmail():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_NewPasswordEmail_3(abeClientInformation, userInterface, newPassword):
    super.jinit_JObject_0()
    self.jfields_NewPasswordEmail()
    self.abeClientInformation = abeClientInformation
    self.userInterface = userInterface
    self.newPassword = newPassword
    return self

func process_0():
    notifyStoreAdmin_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    notifyUser_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func notifyStoreAdmin_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
            self.logUtil.putF_3("notifyStoreAdmin", self, "notifyStoreAdmin")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var emailSubject = (J.jstrs("New Password For User: ") + J.jstr(self.userInterface.getUserName_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var emailBody = (J.jstrs("New Password: ") + J.jstrs(self.newPassword))
        var basicEmailInfo = AdminEmailInfo.new().jinit_AdminEmailInfo_2(emailSubject, emailBody)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var emailInfo = EmailInfo.new().jinit_EmailInfo_1(basicEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(self.abeClientInformation, UserEmailEventNameData.NEWPASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        adminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.NEWPASSWORD, emailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "emailAdmin", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func notifyUser_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
            self.logUtil.putF_3("Email User", self, "notifyUser()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var subject = "New Password"
        var body = (J.jstrs("New Password: ") + J.jstrs(self.newPassword))
        var basicEmailInfo = AdminEmailInfo.new().jinit_AdminEmailInfo_2(subject, body)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var emailInfo = EmailInfo.new().jinit_EmailInfo_1(basicEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userEmailEventHandler = UserEmailEventHandlerSingletons.getInstance_0().getInstance_3(self.abeClientInformation, UserEmailEventNameData.NEWPASSWORD, self.userInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        userEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.NEWPASSWORD, emailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "notifyUser", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

