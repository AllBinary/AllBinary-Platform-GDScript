# Generated Code Do Not Modify
# package taghelpers
class_name OrderHistoryHelper
extends TagHelper

const jinterfaces_OrderHistoryHelper = " "
const jclassname_OrderHistoryHelper = "taghelpers.OrderHistoryHelper"
var logUtil = null
var weblisketSession = null
var storeFrontInterface = null
var propertiesHashMap = null
var pageContext = null
var request = null
var streetAddress = null
var id = null
var groupId = null
var status = null
var newStatus = null

func jfields_OrderHistoryHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OrderHistoryHelper_2(propertiesHashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_OrderHistoryHelper()
    self.propertiesHashMap = propertiesHashMap
    self.pageContext = pageContext
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var storeName = propertiesHashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.newStatus = propertiesHashMap.get_1(OrderHistoryData.STATUS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (storeName != null):
        self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.id = self.request.getParameter_1(OrderData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.groupId = self.request.getParameter_1(ShippingMethodData.GROUP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.newStatus == null):
        self.newStatus = self.request.getParameter_1(OrderHistoryData.STATUS)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setOrderStatus_0():
    while true:
        var success = (J.jstrs("Status successfully set to: ") + J.jstrs(self.status))
        var orderReviewInterface = OrderHistoryFactory.getInstance_1(self.id)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var status = orderReviewInterface.getStatus_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_compareTo_1(status, OrderHistoryData.CANCELLED) == 0):
            return (J.jstrs((J.jstrs("Order ") + J.jstrs(self.id))) + J.jstrs(" Already Cancelled<br/>"))
        elif (J.s_compareTo_1(status, OrderHistoryData.SHIPPED) == 0):
            return (J.jstrs((J.jstrs("Order ") + J.jstrs(self.id))) + J.jstrs(" Already Shipped. You can't cancel a shipped order.<br/>"))
        elif (J.s_compareTo_1(status, OrderHistoryData.PREPROCESSING) == 0):
            return (J.jstrs((J.jstrs("Order ") + J.jstrs(self.id))) + J.jstrs(" has been cancelled.<br/>"))
        elif (J.s_compareTo_1(status, OrderHistoryData.PARTIALLYSHIPPED) == 0):
            return (J.jstrs((J.jstrs("Order ") + J.jstrs(self.id))) + J.jstrs(" Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>"))
        elif (J.s_compareTo_1(status, OrderHistoryData.PROCESSING) == 0):
            var orderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            orderHistoryEntityInterface.setStatus_2(self.id, self.newStatus)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return (J.jstrs((J.jstrs("Order ") + J.jstrs(self.id))) + J.jstrs(" has been cancelled.<br/>"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "setOrderStatus()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return "Error Setting Order Status"
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to set order status"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setOrderStatus()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstrs((J.jstrs((J.jstrs((J.jstrs(error) + J.jstrs("<br/>"))) + J.jstrs("Exception: "))) + J.jstr(e))) + J.jstrs("<br/>"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

