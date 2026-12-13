# Generated Code Do Not Modify
# package views.admin.orderhistory
class_name UserNameOrderHistoryView
extends HttpStoreComponentView

const jinterfaces_UserNameOrderHistoryView = " ValidationComponentInterface DomNodeInterface "
const jclassname_UserNameOrderHistoryView = "views.admin.orderhistory.UserNameOrderHistoryView"
var logUtil = null
var request = null
var userName = null
var shipped = null
var partiallyShipped = null
var processing = null
var preprocessing = null
var cancelled = null
var ON = "on"

func jfields_UserNameOrderHistoryView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_UserNameOrderHistoryView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_UserNameOrderHistoryView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userName = self.request.getParameter_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.preprocessing = self.request.getParameter_1(OrderHistoryData.PREPROCESSINGNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shipped = self.request.getParameter_1(OrderHistoryData.SHIPPEDNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.partiallyShipped = self.request.getParameter_1(OrderHistoryData.PARTIALLYSHIPPEDNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.processing = self.request.getParameter_1(OrderHistoryData.PROCESSINGNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.cancelled = self.request.getParameter_1(OrderHistoryData.CANCELLEDNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68544 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68544
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toXmlNode_1(document):
    while true:
        var node = document.createElement_1(OrderData.ORDERS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var orderHistoryEntity = OrderHistoryEntity.new().jinit_OrderHistoryEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var orderReviewVector = orderHistoryEntity.getOrders_1(self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = orderReviewVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var orderHistory = orderReviewVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var orderHistoryNode = orderHistory.toXmlNode_1(document)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var orderNode = document.createElement_1(orderHistory.getPaymentMethod_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                node.appendChild_1(orderHistory.toXmlNode_1(document))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("Attempt to View a users order history", self, "view")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, OrderHistoryData.PREPROCESSINGNAME, OrderHistoryData.PREPROCESSING))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, OrderHistoryData.PROCESSINGNAME, OrderHistoryData.PROCESSING))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, OrderHistoryData.CANCELLEDNAME, OrderHistoryData.CANCELLED))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, OrderHistoryData.PARTIALLYSHIPPEDNAME, OrderHistoryData.PARTIALLYSHIPPED))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, OrderHistoryData.SHIPPEDNAME, OrderHistoryData.SHIPPED))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, GLOBALS2.VIEWNAME, GLOBALS2.VIEW))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return node
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isValid_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3("Started", self, self.commonStrings.IS_VALID)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(UserName.getInstance_0().isValid_1(self.userName), true):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return false

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    if (self.userName == null):
        return "No User Name Specified<br />"
    if J.jsame(UserName.getInstance_0().isValid_1(self.userName), false):
        return "Invalid User Name<br />"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return "Unknown Error<br />"

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

