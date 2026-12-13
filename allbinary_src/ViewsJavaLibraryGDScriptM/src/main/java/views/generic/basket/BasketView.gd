# Generated Code Do Not Modify
# package views.generic.basket
class_name BasketView
extends HttpStoreComponentView

const jinterfaces_BasketView = " DomNodeInterface "
const jclassname_BasketView = "views.generic.basket.BasketView"
var logUtil = null
var request = null

func jfields_BasketView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasketView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_BasketView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    while true:
        var inventoryEntity = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basketInterface = getWeblisketSession_0().getOrder_0().getBasket_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basketNode = document.createElement_1(BasketData.BASKET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var itemsAndNumberInBasket = basketInterface.getItems_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var numberOfResults = 1
        var items = itemsAndNumberInBasket.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var productArray = items.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(productArray)
        if true:
            var index = 0
            while (index < size):
                var product = J.jnewstring(productArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: break
                var itemInterface = inventoryEntity.getItem_1(product)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (itemInterface != null):
                    var basicItemView = BasicItemView.new().jinit_BasicItemView_2(itemInterface, BasicArrayListD.new().jinit_BasicArrayListD_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var node = basicItemView.toXmlNode_1(document)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var numberInBasket = J.d_toString_0(basketInterface.getNumberOf_1(product))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, BasketData.ITEMTOTALINBASKET, numberInBasket))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var itemPrice = itemInterface.getPrice_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var itemTotal = Money.new().jinit_Money_1(itemPrice)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    itemTotal.multiply_1(J.d_intValue_0(basketInterface.getNumberOf_1(product)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, BasketData.ITEMTOTAL, J.d_toString_0(itemTotal)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    basketNode.appendChild_1(node)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    self.logUtil.putF_3((J.jstrs("Product Failed: ") + J.jstrs(product)), self, "toXmlNode")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                numberOfResults = J.jint(numberOfResults + 1)
                index = J.jint(index + 1)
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
        var jreturnN70102 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70102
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

