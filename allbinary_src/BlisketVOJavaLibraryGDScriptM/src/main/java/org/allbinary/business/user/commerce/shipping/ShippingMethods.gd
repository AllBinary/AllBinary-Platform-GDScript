# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping
class_name ShippingMethods
extends JObject

const jinterfaces_ShippingMethods = " ShippingMethodsInterface "
const jclassname_ShippingMethods = "org.allbinary.business.user.commerce.shipping.ShippingMethods"
var logUtil = null
var commonStrings = null
var shippingVector = null
var defaultShippingMethodInterface = null

func jfields_ShippingMethods():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ShippingMethods_2(abeClientInformation, storeFrontInterface):
    super.jinit_JObject_0()
    self.jfields_ShippingMethods()
    self.defaultShippingMethodInterface = ShippingMethodsFactory.new().jinit_ShippingMethodsFactory_2(abeClientInformation, storeFrontInterface).getDefaultInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shippingVector = ShippingMethodsFactory.new().jinit_ShippingMethodsFactory_2(abeClientInformation, storeFrontInterface).getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func get_0():
    return self.shippingVector

func getShippingInterface_1(name):
    var shipping = null
    var size = self.shippingVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            shipping = self.shippingVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.s_compareTo_1(name, shipping.getName_0()) == 0):
                return shipping
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var error = (J.jstrs("Error Finding Shipping: ") + J.jstrs(name))
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SHIPPINGERROR):
        self.logUtil.putF_3(self.commonStrings.EXCEPTION, self, "getShippingInterface(String name)")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1(error))
    return J.jnil()

func getDefault_0():
    return self.defaultShippingMethodInterface

