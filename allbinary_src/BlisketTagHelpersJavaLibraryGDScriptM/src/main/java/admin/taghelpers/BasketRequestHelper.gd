# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasketRequestHelper
extends TagHelper

const jinterfaces_BasketRequestHelper = " "
const jclassname_BasketRequestHelper = "admin.taghelpers.BasketRequestHelper"
var logUtil = null
var basicItemData = null
var weblisketSession = null
var storeFrontInterface = null
var propertiesHashMap = null
var pageContext = null
var request = null
var id = null
var num = null
var MAX = 200

func jfields_BasketRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_BasketRequestHelper_2(propertiesHashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_BasketRequestHelper()
    self.propertiesHashMap = propertiesHashMap
    self.pageContext = pageContext
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var storeName = propertiesHashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (storeName != null):
        self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.storeFrontInterface = StoreFront.new().jinit_StoreFront_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(propertiesHashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.id = self.request.getParameter_1(self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.num = self.request.getParameter_1(BasketData.ITEMTOTALINBASKET)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addItemToBasket_0():
    while true:
        if ((self.id != null) and (self.num != null)):
            var basket = self.weblisketSession.getOrder_0().getBasket_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(self.id) == null):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            basket.addItem_2(self.id, self.num)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3("Successfully added item to Basket", self, "addItemToBasket()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "addItemToBasket()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func removeItemFromBasket_0():
    while true:
        if (self.id != null):
            var basket = self.weblisketSession.getOrder_0().getBasket_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            basket.removeItem_1(self.id)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3("Successfully removed item from Basket", self, "removeItemFromBasket()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "removeItemFromBasket()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func adjustBasket_0():
    while true:
        var basket = self.weblisketSession.getOrder_0().getBasket_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.id != null) and (self.num != null)):
            basket.adjustItem_2(self.id, self.num)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3("Successfull Adjusted Basket", self, "adjustBasket()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "adjustBasket()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

