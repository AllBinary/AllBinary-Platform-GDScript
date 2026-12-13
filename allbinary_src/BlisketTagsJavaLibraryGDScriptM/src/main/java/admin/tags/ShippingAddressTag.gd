# Generated Code Do Not Modify
# package admin.tags
class_name ShippingAddressTag
extends TableTag

const jinterfaces_ShippingAddressTag = " "
const jclassname_ShippingAddressTag = "admin.tags.ShippingAddressTag"
var logUtil = null
var value = null

func jfields_ShippingAddressTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ShippingAddressTag_0():
    super.jinit_TableTag_0()
    self.jfields_ShippingAddressTag()
    setTagHelperFactory_1(ShippingAddressHelperFactory.new().jinit_ShippingAddressHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(ShippingAddressHelperFactory.new().jinit_ShippingAddressHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setValue_1(value):
    self.value = value

func set_0():
    while true:
        var anyType = ShippingAddressHelperFactory.new().jinit_ShippingAddressHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("set", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to set Shipping Address"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "set()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func setToBillingAddress_0():
    while true:
        var anyType = ShippingAddressHelperFactory.new().jinit_ShippingAddressHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("setToBillingAddress", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed Setting Shipping address to Billing Address"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setShippingAddressToBillingAddress()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if isEnabled_0():
            if (getCommand_0() != null):
                if (J.d_compareTo_1(getCommand_0(), ShippingAddressData.SELECT) == 0):
                    set_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return self.EVAL_BODY_INCLUDE
                elif (J.d_compareTo_1(getCommand_0(), ShippingAddressData.SETTOBILLINGADDRESS) == 0):
                    setToBillingAddress_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    var jreturnN68724 = super.doStartTag_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return jreturnN68724
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(ShippingAddressTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ShippingAddressTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ShippingAddressTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

