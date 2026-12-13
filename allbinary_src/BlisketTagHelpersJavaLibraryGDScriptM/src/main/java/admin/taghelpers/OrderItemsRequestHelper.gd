# Generated Code Do Not Modify
# package admin.taghelpers
class_name OrderItemsRequestHelper
extends TagHelper

const jinterfaces_OrderItemsRequestHelper = " "
const jclassname_OrderItemsRequestHelper = "admin.taghelpers.OrderItemsRequestHelper"
var logUtil = null
var request = null
var id = null
var groupId = null
var status = null

func jfields_OrderItemsRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OrderItemsRequestHelper_2(hashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_OrderItemsRequestHelper()
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.id = self.request.getParameter_1(OrderData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.groupId = self.request.getParameter_1(ShippingMethodData.GROUP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.status = self.request.getParameter_1(OrderHistoryData.STATUS)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setOrderStatus_1(newStatus):
    while true:
        if (newStatus == null):
            newStatus = self.status
        var success = (J.jstrs("Status successfully set to: ") + J.jstrs(newStatus))
        OrderItemsEntityFactory.getInstance_0().setStatus_3(self.id, self.groupId, newStatus)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "setOrderStatus(newStatus)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view order table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setOrderStatus(newStatus)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func setOrderStatus_0():
    while true:
        var success = (J.jstrs("Status successfully set to: ") + J.jstrs(self.status))
        OrderItemsEntityFactory.getInstance_0().setStatus_3(self.id, self.groupId, self.status)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "setOrderStatus(newStatus)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view order table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setOrderStatus(newStatus)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

