# Generated Code Do Not Modify
# package taghelpers
class_name InventoryHelper
extends TagHelper

const jinterfaces_InventoryHelper = " "
const jclassname_InventoryHelper = "taghelpers.InventoryHelper"
var logUtil = null
var basicItemData = null
var weblisketSession = null
var response = null
var request = null
var streetAddress = null
var id = null
var searchRequest = null

func jfields_InventoryHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_InventoryHelper_2(propertiesHashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_InventoryHelper()
    self.response = pageContext.getResponse_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var storeName = propertiesHashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var xslFile = propertiesHashMap.get_1(TransformInfoData.getInstance_0().TEMPLATEFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (storeName != null):
        var storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var contentType = AcceptableResponseGenerator.getInstance_0().get_1(self.request)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var searchParams = SearchParams.new().jinit_SearchParams_1(self.request)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.searchRequest = SearchRequest.new().jinit_SearchRequest_6(storeFrontInterface, searchParams, xslFile, contentType, propertiesHashMap, pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.id = self.request.getParameter_1(self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return

func viewSummary_0():
    while true:
        var inventoryViewSearchInterface = InventoryViewFactory.getInstance_1(self.searchRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = inventoryViewSearchInterface.getProduct_1(self.id)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3("Successfull Inventory View Summary", self, "viewSummary()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to View Summary"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "viewSummary()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstrs((J.jstrs((J.jstrs((J.jstrs(error) + J.jstrs("<br>"))) + J.jstrs("Exception: "))) + J.jstr(e))) + J.jstrs("<br>"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func search_0():
    while true:
        var stringUtil = StringUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keywords = self.searchRequest.getParams_0().get_0().get_1(self.basicItemData.KEYWORDS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((keywords == null) or (J.s_compareTo_1(keywords, stringUtil.EMPTY_STRING) == 0)):
            return "Please enter a keyword in the search field above the Search button."
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inventoryViewSearchInterface = InventoryViewFactory.getInstance_1(self.searchRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = inventoryViewSearchInterface.searchSingleDynamicPage_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3("Successful Inventory Dynamic Search", self, "searchSingleDynamicPage()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to search Inventory by keyword"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "searchSingleDynamicPage()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstrs((J.jstrs((J.jstrs((J.jstrs(error) + J.jstrs("<br>"))) + J.jstrs("Exception: "))) + J.jstr(e))) + J.jstrs("<br>"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

