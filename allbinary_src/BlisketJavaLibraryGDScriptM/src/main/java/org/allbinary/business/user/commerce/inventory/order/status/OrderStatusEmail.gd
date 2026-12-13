# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order.status
class_name OrderStatusEmail
extends JObject

const jinterfaces_OrderStatusEmail = " "
const jclassname_OrderStatusEmail = "org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail"
var logUtil = null
var commonStrings = null
var abeClientInformation = null
var orderHistory = null
var storeFrontInterface = null
var user = null

func jfields_OrderStatusEmail():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_OrderStatusEmail_2(abeClientInformation, orderHistory):
    super.jinit_JObject_0()
    self.jfields_OrderStatusEmail()
    self.abeClientInformation = abeClientInformation
    self.orderHistory = orderHistory
    var storeName = orderHistory.getStoreName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.user = UserEntityFactory.getInstance_0().getUser_1(orderHistory.getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func process_0():
    notifyStoreAdmin_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    notifyUser_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func notifyStoreAdmin_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
            self.logUtil.putF_3("Order Email", self, "emailStoreAdmin")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var adminEmailSubject = (J.jstrs((J.jstrs("Order ") + J.jstr(self.orderHistory.getStatus_0()))) + J.jstrs(" Attempt"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var adminEmailTextBody = (J.jstrs((J.jstrs((J.jstrs("Order attempt: ") + J.jstr(self.orderHistory.getId_0()))) + J.jstrs(" Preprocessing by: "))) + J.jstr(self.user.getUserName_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var adminBasicEmailInfo = AdminEmailInfo.new().jinit_AdminEmailInfo_2(adminEmailSubject, adminEmailTextBody)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeAdminBasicEmailInfo = StoreEmailInfo.new().jinit_StoreEmailInfo_3(self.storeFrontInterface, adminEmailSubject, adminEmailTextBody)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeAdminEmailInfo = EmailInfo.new().jinit_EmailInfo_1(storeAdminBasicEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var adminEmailInfo = EmailInfo.new().jinit_EmailInfo_1(adminBasicEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userEmailEventNameData = UserEmailEventNameData.getInstance_1(self.orderHistory.getStatus_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(self.abeClientInformation, userEmailEventNameData)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeAdminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_3(userEmailEventNameData, self.abeClientInformation, self.storeFrontInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        storeAdminUserEmailEventHandler.receiveEmailInfo_2(userEmailEventNameData, storeAdminEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        adminUserEmailEventHandler.receiveEmailInfo_2(userEmailEventNameData, adminEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "emailAdmin", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func notifyUser_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
            self.logUtil.putF_3("Email User", self, "notifyUser()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var subject = (J.jstrs((J.jstrs("Order ") + J.jstr(self.orderHistory.getStatus_0()))) + J.jstrs(" Attempt"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var textBody = (J.jstrs((J.jstrs((J.jstrs("Order attempt: ") + J.jstr(self.orderHistory.getId_0()))) + J.jstrs(" Preprocessing by: "))) + J.jstr(self.user.getUserName_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicEmailInfo = StoreEmailInfo.new().jinit_StoreEmailInfo_3(self.storeFrontInterface, subject, textBody)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var emailInfo = EmailInfo.new().jinit_EmailInfo_1(basicEmailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userEmailEventNameData = UserEmailEventNameData.getInstance_1(self.orderHistory.getStatus_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userEmailEventHandler = UserEmailEventHandlerSingletons.getInstance_0().getInstance_3(self.abeClientInformation, userEmailEventNameData, self.user)
        if JThrowable.any_pending and JThrowable.pending != null: break
        userEmailEventHandler.receiveEmailInfo_2(userEmailEventNameData, emailInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "notifyUser", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

