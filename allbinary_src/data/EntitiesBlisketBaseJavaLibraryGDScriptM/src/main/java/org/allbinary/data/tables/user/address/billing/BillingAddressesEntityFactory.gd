# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.billing
class_name BillingAddressesEntityFactory
extends JObject

const jinterfaces_BillingAddressesEntityFactory = " "
const jclassname_BillingAddressesEntityFactory = "org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_BillingAddressesEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_BillingAddressesEntityFactory()
    instance = value
    return value

static var jclinitstate_BillingAddressesEntityFactory = false
static func jclinit_BillingAddressesEntityFactory():
    if jclinitstate_BillingAddressesEntityFactory:
        return
    jclinitstate_BillingAddressesEntityFactory = true
    instance = BillingAddressesEntityFactory.new().jinit_BillingAddressesEntityFactory_0()

func jfields_BillingAddressesEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_BillingAddressesEntityFactory()
    return BillingAddressesEntityFactory.instance

func jinit_BillingAddressesEntityFactory_0():
    jclinit_BillingAddressesEntityFactory()
    super.jinit_JObject_0()
    self.jfields_BillingAddressesEntityFactory()
    pass
    return self

func getInstance_1(userName):
    while true:
        var jreturnN67617 = BillingAddressesEntity.new().jinit_BillingAddressesEntity_1(userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67617
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

