# Generated Code Do Not Modify
# package admin.taghelpers
class_name QuoteRequestHelper
extends ModifyTable

const jinterfaces_QuoteRequestHelper = " "
const jclassname_QuoteRequestHelper = "admin.taghelpers.QuoteRequestHelper"
var logUtil = null
var weblisketSession = null
var storeFrontInterface = null
var quoteRequest = null

func jfields_QuoteRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_QuoteRequestHelper_2(hashMap, pageContext):
    super.jinit_ModifyTable_0()
    self.jfields_QuoteRequestHelper()
    var request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.quoteRequest = QuoteRequest.new().jinit_QuoteRequest_2(self.weblisketSession.getUserName_0(), request)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var storeName = hashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (storeName != null):
        self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    return self.quoteRequest.isValid_0()

func validationInfo_0():
    return self.quoteRequest.validationInfo_0()

func insert_0():
    while true:
        var values = self.quoteRequest.toVector_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = "New QuoteRequest Successfully added to the QuoteRequest Table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "add()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to add QuoteRequest"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "add()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_0():
    while true:
        var values = self.quoteRequest.toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().update_2(self.quoteRequest.getUserName_0(), values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = "New QuoteRequest Successfully updated"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to update QuoteRequest"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func delete_0():
    return self.commonStrings.NOT_IMPLEMENTED

