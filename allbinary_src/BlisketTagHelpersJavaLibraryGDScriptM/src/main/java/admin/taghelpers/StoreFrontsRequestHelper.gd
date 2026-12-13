# Generated Code Do Not Modify
# package admin.taghelpers
class_name StoreFrontsRequestHelper
extends ModifyTable

const jinterfaces_StoreFrontsRequestHelper = " "
const jclassname_StoreFrontsRequestHelper = "admin.taghelpers.StoreFrontsRequestHelper"
var logUtil = null
var abeClientInformation = null
var pageContext = null
var request = null
var weblisketSession = null
var storeName = null
var modifyingStoreFrontInterface = null
var portion = null

func jfields_StoreFrontsRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_StoreFrontsRequestHelper_2(hashMap, pageContext):
    super.jinit_ModifyTable_0()
    self.jfields_StoreFrontsRequestHelper()
    self.pageContext = pageContext
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.portion = Portion.new().jinit_Portion_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.storeName = self.weblisketSession.getStoreName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modifyingStoreFrontInterface = StoreFront.new().jinit_StoreFront_1(self.request)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    while true:
        var success = "Updated Successfully"
        var hashMapData = self.modifyingStoreFrontInterface.toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().update_1(hashMapData)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to update storefronts table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func sendStoreCreatedEmails_0():
    var storeManagerEmailSubject = (J.jstrs("Store Manager Nofification For Store: ") + J.jstrs(self.modifyingStoreFrontInterface.getName_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminEmailSubject = (J.jstrs("Admin Notification For Store: ") + J.jstrs(self.modifyingStoreFrontInterface.getName_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Store Created: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.modifyingStoreFrontInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("\n\n")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Click here for the Admin Interface:\n")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.modifyingStoreFrontInterface.getCurrentHomeHostName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("/admin/login.jsp\n\n")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Goto Your Store:\n")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.modifyingStoreFrontInterface.getCurrentHomeHostName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.modifyingStoreFrontInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("/index.jsp")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("\n\n")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("UserName: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.weblisketSession.getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminEmailTextBody = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminBasicEmailInfo = AdminEmailInfo.new().jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var storeAdminBasicEmailInfo = StoreEmailInfo.new().jinit_StoreEmailInfo_3(self.modifyingStoreFrontInterface, storeManagerEmailSubject, adminEmailTextBody)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var storeAdminEmailInfo = EmailInfo.new().jinit_EmailInfo_1(storeAdminBasicEmailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminEmailInfo = EmailInfo.new().jinit_EmailInfo_1(adminBasicEmailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(self.abeClientInformation, UserEmailEventNameData.STORECREATED)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var storeAdminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(UserEmailEventNameData.STORECREATED, self.abeClientInformation, self.modifyingStoreFrontInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    storeAdminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.STORECREATED, storeAdminEmailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return
    adminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.STORECREATED, adminEmailInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return

func install_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Intall StoreFront Successfully: ")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.appendint_1(J.d_intValue_0(self.portion.getCurrent_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(" of ")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.appendint_1(J.d_intValue_0(self.portion.getTotal_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.modifyingStoreFrontInterface.install_2(J.d_intValue_0(self.portion.getCurrent_0()), J.d_intValue_0(self.portion.getTotal_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "install()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to Install storefront"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "install()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func insert_0():
    while true:
        var success = "Added Successfully"
        var values = self.modifyingStoreFrontInterface.toVector_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "insert()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to add storefront"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "insert()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func delete_0():
    while true:
        var success = "Delete Successfully"
        StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().delete_1(self.storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "delete()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to delete storefronts table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "delete()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

