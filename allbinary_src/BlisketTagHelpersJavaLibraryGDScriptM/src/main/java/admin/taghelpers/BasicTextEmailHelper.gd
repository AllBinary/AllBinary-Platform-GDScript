# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasicTextEmailHelper
extends TagHelper

const jinterfaces_BasicTextEmailHelper = " "
const jclassname_BasicTextEmailHelper = "admin.taghelpers.BasicTextEmailHelper"
var abeClientInformation = null
var hashMap = null
var pageContext = null

func jfields_BasicTextEmailHelper():
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_BasicTextEmailHelper_2(hashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_BasicTextEmailHelper()
    self.pageContext = pageContext
    self.hashMap = hashMap
    return self

func send_0():
    var adminEmailSubject = self.hashMap.get_1("Subject")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminEmailTextBody = self.hashMap.get_1("Body")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminBasicEmailInfo = AdminEmailInfo.new().jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminEmailInfo = EmailInfo.new().jinit_EmailInfo_1(adminBasicEmailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(self.abeClientInformation, UserEmailEventNameData.INSTALLER)
    if JThrowable.any_pending and JThrowable.pending != null: return
    adminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.INSTALLER, adminEmailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return

