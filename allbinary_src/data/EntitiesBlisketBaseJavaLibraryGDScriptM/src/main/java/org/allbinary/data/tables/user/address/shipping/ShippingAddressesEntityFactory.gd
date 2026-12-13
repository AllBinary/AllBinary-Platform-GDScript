# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.shipping
class_name ShippingAddressesEntityFactory
extends JObject

const jinterfaces_ShippingAddressesEntityFactory = " "
const jclassname_ShippingAddressesEntityFactory = "org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_ShippingAddressesEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_ShippingAddressesEntityFactory()
    instance = value
    return value

static var jclinitstate_ShippingAddressesEntityFactory = false
static func jclinit_ShippingAddressesEntityFactory():
    if jclinitstate_ShippingAddressesEntityFactory:
        return
    jclinitstate_ShippingAddressesEntityFactory = true
    instance = ShippingAddressesEntityFactory.new().jinit_ShippingAddressesEntityFactory_0()

func jfields_ShippingAddressesEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ShippingAddressesEntityFactory()
    return ShippingAddressesEntityFactory.instance

func jinit_ShippingAddressesEntityFactory_0():
    jclinit_ShippingAddressesEntityFactory()
    super.jinit_JObject_0()
    self.jfields_ShippingAddressesEntityFactory()
    pass
    return self

func getInstance_1(userName):
    while true:
        var jreturnN67617 = ShippingAddressesEntity.new().jinit_ShippingAddressesEntity_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67617
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "getShippingAddressesEntityInstance()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

