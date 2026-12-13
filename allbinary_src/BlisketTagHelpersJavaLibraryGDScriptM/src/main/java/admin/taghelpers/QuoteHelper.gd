# Generated Code Do Not Modify
# package admin.taghelpers
class_name QuoteHelper
extends BasicTable

const jinterfaces_QuoteHelper = " "
const jclassname_QuoteHelper = "admin.taghelpers.QuoteHelper"
var logUtil = null
var abeClientInformation = null
var weblisketSession = null
var storeFrontInterface = null
var portion = null

func jfields_QuoteHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_QuoteHelper_2(hashMap, pageContext):
    super.jinit_BasicTable_0()
    self.jfields_QuoteHelper()
    var storeName = hashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (storeName != null):
        self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.storeFrontInterface = StoreFront.new().jinit_StoreFront_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.portion = Portion.new().jinit_Portion_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func emailUser_1(quoteRequest):
    var user = UserEntityFactory.getInstance_0().getUser_1(quoteRequest.getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var userEmailSubject = "Quote Request Receipt"
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("This is just a verification email. ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("We usually respond to quote request within 24 hours.")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("\n\nThank You For Your Business.")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var userEmailTextBody = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var basicEmailInfo = StoreEmailInfo.new().jinit_StoreEmailInfo_3(self.storeFrontInterface, userEmailSubject, userEmailTextBody)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var emailInfo = EmailInfo.new().jinit_EmailInfo_1(basicEmailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var userEmailEventHandler = UserEmailEventHandlerSingletons.getInstance_0().getInstance_3(self.abeClientInformation, UserEmailEventNameData.QUOTEREQUEST, user)
    if JThrowable.any_pending and JThrowable.pending != null: return
    userEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.QUOTEREQUEST, emailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return

func emailAdmins_1(quoteRequest):
    var adminEmailSubject = "Quote Request"
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("\nUserName: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(quoteRequest.getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("\nProject Info: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(quoteRequest.getProjectInfo_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("\nUser Comments: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(quoteRequest.getUserComments_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("\nBudget: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(quoteRequest.getBudget_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("\nTime Frame: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(quoteRequest.getTimeFrame_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("\nComments: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(quoteRequest.getComments_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminEmailTextBody = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var basicEmailInfo = StoreEmailInfo.new().jinit_StoreEmailInfo_3(self.storeFrontInterface, adminEmailSubject, adminEmailTextBody)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var emailInfo = EmailInfo.new().jinit_EmailInfo_1(basicEmailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var storeAdminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(self.abeClientInformation, UserEmailEventNameData.QUOTEREQUEST)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(UserEmailEventNameData.QUOTEREQUEST, self.abeClientInformation, self.storeFrontInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    storeAdminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.QUOTEREQUEST, emailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return
    adminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.QUOTEREQUEST, emailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return

func email_0():
    while true:
        var quoteRequestEntity = QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userName = self.weblisketSession.getUserName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var vector = quoteRequestEntity.getIds_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var id = 0
        var size = vector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var nextId = J.d_intValue_0((vector.get_1(index)))
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (id < nextId):
                    id = nextId
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var quoteRequest = quoteRequestEntity.get_2(userName, id)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (quoteRequest != null):
            emailUser_1(quoteRequest)
            if JThrowable.any_pending and JThrowable.pending != null: break
            emailAdmins_1(quoteRequest)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return "Thank You For Your Business.<p/>"
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1("No Quote Request"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "email", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Thank You For Your Business.<p>"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func drop_0():
    while true:
        var success = QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().dropTable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, self.commonStrings.DROP)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to drop QuoteRequest table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func create_0():
    while true:
        var success = QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().createTable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "create()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to create new QuoteRequest table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "create()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func restore_0():
    while true:
        var success = "Restore Successful"
        var result = AbSqlTableUtil.getInstance_0().restoreTable_2(QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0(), self.portion)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "restore()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to restore backup"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "restore()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func backup_0():
    while true:
        var success = "Restore Successful"
        var result = AbSqlTableUtil.getInstance_0().backupTable_1(QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "backup()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to make backup"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "backup()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

