# Generated Code Do Not Modify
# package admin.taghelpers
class_name OrderHistoryRequestHelper
extends TagHelper

const jinterfaces_OrderHistoryRequestHelper = " "
const jclassname_OrderHistoryRequestHelper = "admin.taghelpers.OrderHistoryRequestHelper"
var logUtil = null
var abeClientInformation = null
var request = null
var id = null
var groupId = null
var status = null

func jfields_OrderHistoryRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_OrderHistoryRequestHelper_2(hashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_OrderHistoryRequestHelper()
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

func setOrderStatus_0():
    while true:
        if (J.s_compareTo_1(self.groupId, CommonPhoneStrings.getInstance_0().ZERO) != 0):
            if OrderItemsEntityFactory.getInstance_0().isEverythingShipped_1(self.id):
                self.status = OrderHistoryData.SHIPPED
            else:
                self.status = OrderHistoryData.PARTIALLYSHIPPED
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = (J.jstrs("Status successfully set to: ") + J.jstrs(self.status))
        OrderHistoryEntityFactory.getInstance_0().setStatus_2(self.id, self.status)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3("Success", self, "setOrderStatus()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to set order status"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setOrderStatus()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func setOrderStatus_1(newStatus):
    while true:
        if (newStatus == null):
            newStatus = self.status
        var success = (J.jstrs("Status successfully set to: ") + J.jstrs(newStatus))
        OrderHistoryEntityFactory.getInstance_0().setStatus_2(self.id, newStatus)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var orderHistory = OrderHistoryEntityFactory.getInstance_0().getOrder_1(self.id)
        if JThrowable.any_pending and JThrowable.pending != null: break
        OrderStatusEmail.new().jinit_OrderStatusEmail_2(self.abeClientInformation, orderHistory).process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3("Success", self, "setOrderStatus()")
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

