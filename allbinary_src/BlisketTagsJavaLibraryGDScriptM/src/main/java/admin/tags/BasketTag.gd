# Generated Code Do Not Modify
# package admin.tags
class_name BasketTag
extends CustomTagSupport

const jinterfaces_BasketTag = " "
const jclassname_BasketTag = "admin.tags.BasketTag"
var logUtil = null
var command = null
var storeName = null
var propertiesHashMap = null

func jfields_BasketTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasketTag_0():
    super.jinit_CustomTagSupport_0()
    self.jfields_BasketTag()
    pass
    return self

func setCommand_1(command):
    self.command = command

func setStoreName_1(value):
    self.storeName = value

func isBasketEmpty_0():
    while true:
        var anyType = BasketHelperFactory.new().jinit_BasketHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = J.d_getClass_0(anyType).getMethod_2("isBasketEmpty", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var emptyBoolean = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67996 = J.d_booleanValue_0(emptyBoolean)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67996
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "isBasketEmpty()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false

func addItemToBasket_0():
    while true:
        var anyType = BasketRequestHelperFactory.new().jinit_BasketRequestHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = J.d_getClass_0(anyType).getMethod_2("addItemToBasket", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var emptyBoolean = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68467 = J.d_booleanValue_0(emptyBoolean)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68467
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to add item from Basket"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "addItemToBasket()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func removeItemFromBasket_0():
    while true:
        var anyType = BasketRequestHelperFactory.new().jinit_BasketRequestHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = J.d_getClass_0(anyType).getMethod_2("removeItemFromBasket", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var emptyBoolean = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68969 = J.d_booleanValue_0(emptyBoolean)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68969
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to remove item from Basket"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "removeItemFromBasket()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func adjustBasket_0():
    while true:
        var anyType = BasketRequestHelperFactory.new().jinit_BasketRequestHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = J.d_getClass_0(anyType).getMethod_2("adjustBasket", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var emptyBoolean = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69471 = J.d_booleanValue_0(emptyBoolean)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69471
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return false
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to Adjust Basket"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "adjustBasket()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func doStartTag_0():
    while true:
        if (self.command != null):
            self.propertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.propertiesHashMap.put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.s_compareTo_1(self.command, BasketData.INSERT) == 0):
                if (not addItemToBasket_0()):
                    self.pageContext.getOut_0().println_1("Item is not currently being sold.<p/>")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.s_compareTo_1(self.command, BasketData.DELETE) == 0):
                removeItemFromBasket_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.s_compareTo_1(self.command, BasketData.ADJUST) == 0):
                adjustBasket_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.s_compareTo_1(self.command, BasketData.ISEMPTY) == 0):
                if isBasketEmpty_0():
                    return self.EVAL_BODY_INCLUDE
                else:
                    return J.jstaticof(BasketTag, "SKIP_BODY")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(BasketTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(BasketTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(BasketTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

