# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasketHelper
extends TagHelper

const jinterfaces_BasketHelper = " "
const jclassname_BasketHelper = "admin.taghelpers.BasketHelper"
var logUtil = null
var weblisketSession = null
var storeFrontInterface = null
var propertiesHashMap = null
var pageContext = null
var MAX = 200

func jfields_BasketHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasketHelper_2(hashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_BasketHelper()
    self.propertiesHashMap = hashMap
    self.pageContext = pageContext
    var storeName = self.propertiesHashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (storeName != null):
        self.storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isBasketEmpty_0():
    while true:
        var basket = self.weblisketSession.getOrder_0().getBasket_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.d_intValue_0(basket.getNumberOfItems_0()) <= 0):
            return true
        else:
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isBasketEmpty()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

