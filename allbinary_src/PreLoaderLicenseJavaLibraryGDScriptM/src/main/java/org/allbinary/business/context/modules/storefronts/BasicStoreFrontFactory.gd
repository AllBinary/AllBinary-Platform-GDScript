# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefronts
class_name BasicStoreFrontFactory
extends JObject

const jinterfaces_BasicStoreFrontFactory = " "
const jclassname_BasicStoreFrontFactory = "org.allbinary.business.context.modules.storefronts.BasicStoreFrontFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_BasicStoreFrontFactory()
    return instance
static func jset_instance(value):
    jclinit_BasicStoreFrontFactory()
    instance = value
    return value

static var jclinitstate_BasicStoreFrontFactory = false
static func jclinit_BasicStoreFrontFactory():
    if jclinitstate_BasicStoreFrontFactory:
        return
    jclinitstate_BasicStoreFrontFactory = true
    instance = BasicStoreFrontFactory.new().jinit_BasicStoreFrontFactory_0()

func jfields_BasicStoreFrontFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_BasicStoreFrontFactory()
    return BasicStoreFrontFactory.instance

func jinit_BasicStoreFrontFactory_0():
    jclinit_BasicStoreFrontFactory()
    super.jinit_JObject_0()
    self.jfields_BasicStoreFrontFactory()
    pass
    return self

func getInstance_1(storeName):
    while true:
        var storeFronts = BasicStoreFrontsEntity.new().jinit_BasicStoreFrontsEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67607 = storeFronts.getStoreFrontInterface_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67607
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().FACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

