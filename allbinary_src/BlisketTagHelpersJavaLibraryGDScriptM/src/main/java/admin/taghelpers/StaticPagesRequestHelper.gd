# Generated Code Do Not Modify
# package admin.taghelpers
class_name StaticPagesRequestHelper
extends AbContext

const jinterfaces_StaticPagesRequestHelper = " TagHelperInterface "
const jclassname_StaticPagesRequestHelper = "admin.taghelpers.StaticPagesRequestHelper"
var logUtil = null
var abeClientInformation = null
var request = null
var storeName = null
var searchParams = null
var xslFile = null

func jfields_StaticPagesRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_StaticPagesRequestHelper_2(propertiesHashMap, pageContext):
    super.jinit_AbContext_2(propertiesHashMap, pageContext)
    self.jfields_StaticPagesRequestHelper()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.xslFile = propertiesHashMap.get_1(TransformInfoData.getInstance_0().TEMPLATEFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.storeName = self.request.getParameter_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.searchParams = SearchParams.new().jinit_SearchParams_1(self.request)
    if JThrowable.any_pending and JThrowable.pending != null: return

func email_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
            self.logUtil.putF_3("Generated Static Pages Notification Email", self, "email")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontInterface = StoreFrontFactory.getInstance_1(self.storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var adminEmailSubject = "Generated Static Pages Email Notification"
        var adminEmailTextBody = (J.jstrs("Generated static pages for store: ") + J.jstrs(self.storeName))
        var adminBasicEmailInfo = AdminEmailInfo.new().jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeAdminBasicEmailInfo = StoreEmailInfo.new().jinit_StoreEmailInfo_3(storeFrontInterface, adminEmailSubject, adminEmailTextBody)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeAdminEmailInfo = EmailInfo.new().jinit_EmailInfo_1(storeAdminBasicEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var adminEmailInfo = EmailInfo.new().jinit_EmailInfo_1(adminBasicEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(self.abeClientInformation, UserEmailEventNameData.STOREGENERATINGSTATICPAGES)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeAdminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, self.abeClientInformation, storeFrontInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        storeAdminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, storeAdminEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        adminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, adminEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "email", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func generateStaticPages_0():
    while true:
        var contentType = AcceptableResponseGenerator.getInstance_0().get_1(self.request)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var searchRequest = SearchRequest.new().jinit_SearchRequest_6(null, self.searchParams, self.xslFile, contentType, getPropertiesHashMap_0(), getPageContext_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = ProductListingFactory.getInstance_1(searchRequest).generateAll_1(self.storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        email_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "generateStaticPages()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to generate staticpages table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generateStaticPages()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func makePublic_0():
    while true:
        var storeFrontInterface = StoreFrontFactory.getInstance_1(self.storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fromAbPath = AbPath.new().jinit_AbPath_2((J.jstrs(storeFrontInterface.getTestHtmlPath_0()) + J.jstr(storeFrontInterface.getStaticPath_0())), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var toAbPath = AbPath.new().jinit_AbPath_2((J.jstrs((J.jstrs((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstrs(storeFrontInterface.getName_0()))) + J.jstrs(AbPathData.getInstance_0().SEPARATOR))) + J.jstr(storeFrontInterface.getStaticPath_0())), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        FileUtil.getInstance_0().copy_2(fromAbPath, toAbPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = "Made Public"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "makePublic()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to makePublic"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "makePublic()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

