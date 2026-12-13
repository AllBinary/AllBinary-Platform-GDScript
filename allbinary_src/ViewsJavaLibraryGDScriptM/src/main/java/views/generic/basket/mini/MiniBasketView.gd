# Generated Code Do Not Modify
# package views.generic.basket.mini
class_name MiniBasketView
extends HttpStoreComponentView

const jinterfaces_MiniBasketView = " DomNodeInterface "
const jclassname_MiniBasketView = "views.generic.basket.mini.MiniBasketView"
var logUtil = null

func jfields_MiniBasketView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_MiniBasketView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_MiniBasketView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    while true:
        var basketInterface = getWeblisketSession_0().getOrder_0().getBasket_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basketNode = document.createElement_1(BasketData.BASKET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var totalNumberNode = document.createElement_1(SearchData.TOTAL_NUMBER_ITEMS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var totalNumberTextNode = document.createTextNode_1(J.d_toString_0(basketInterface.getNumberOfItems_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        totalNumberNode.appendChild_1(totalNumberTextNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var totalWeightNode = document.createElement_1(BasketData.TOTALWEIGHT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var totalWeightTextNode = document.createTextNode_1(J.d_toString_0(basketInterface.getTotalWeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        totalWeightNode.appendChild_1(totalWeightTextNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var subTotalNode = document.createElement_1(BasketData.SUBTOTAL)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var subTotalTextNode = document.createTextNode_1(J.d_toString_0(basketInterface.getSubTotal_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        subTotalNode.appendChild_1(subTotalTextNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        basketNode.appendChild_1(totalNumberNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        basketNode.appendChild_1(totalWeightNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        basketNode.appendChild_1(subTotalNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return basketNode
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68532 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68532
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

