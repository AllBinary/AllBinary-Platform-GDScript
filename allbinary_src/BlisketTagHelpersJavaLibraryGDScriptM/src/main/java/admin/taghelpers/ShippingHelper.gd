# Generated Code Do Not Modify
# package admin.taghelpers
class_name ShippingHelper
extends TagHelper

const jinterfaces_ShippingHelper = " "
const jclassname_ShippingHelper = "admin.taghelpers.ShippingHelper"
var logUtil = null
var weblisketSession = null
var storeFrontInterface = null
var propertiesHashMap = null
var pageContext = null
var request = null
var shippingType = null

func jfields_ShippingHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ShippingHelper_2(hashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_ShippingHelper()
    self.pageContext = pageContext
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var storeName = hashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (storeName != null):
        self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.shippingType = self.request.getParameter_1(ShippingMethodData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setShippingType_0():
    while true:
        var success = "Successfully Set Shipping Type"
        var order = self.weblisketSession.getOrder_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        order.setShippingMethod_1(self.shippingType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "setShippingType()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view Shipping Type"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setShippingType()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

