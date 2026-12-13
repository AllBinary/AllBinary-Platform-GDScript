# Generated Code Do Not Modify
# package views.generic.order
class_name OrderView
extends HttpStoreComponentView

const jinterfaces_OrderView = " DomNodeInterface "
const jclassname_OrderView = "views.generic.order.OrderView"
var logUtil = null
var request = null
var order = null
var orderHistory = null
var basketReview = null

func jfields_OrderView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OrderView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_OrderView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    var id = self.request.getParameter_1(OrderData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (id == null):
        id = getWeblisketSession_0().getOrder_0().getId_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.order = Order.new().jinit_Order_1(Basket.new().jinit_Basket_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.order.setId_1(id)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toXmlNode_1(document):
    while true:
        var orderHistoryNode = self.orderHistory.toXmlNode_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var node = document.createElement_1(self.orderHistory.getPaymentMethod_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        orderHistoryNode.appendChild_1(self.basketReview.toXmlNode_1(document))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(orderHistoryNode)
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

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68575 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68575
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

