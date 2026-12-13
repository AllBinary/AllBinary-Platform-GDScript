# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.options
class_name XmlOptionItemsEntityFactory
extends JObject

const jinterfaces_XmlOptionItemsEntityFactory = " "
const jclassname_XmlOptionItemsEntityFactory = "org.allbinary.data.tables.user.commerce.inventory.item.options.XmlOptionItemsEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_XmlOptionItemsEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_XmlOptionItemsEntityFactory()
    instance = value
    return value

static var jclinitstate_XmlOptionItemsEntityFactory = false
static func jclinit_XmlOptionItemsEntityFactory():
    if jclinitstate_XmlOptionItemsEntityFactory:
        return
    jclinitstate_XmlOptionItemsEntityFactory = true
    instance = XmlOptionItemsEntityFactory.new().jinit_XmlOptionItemsEntityFactory_0()

func jfields_XmlOptionItemsEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_XmlOptionItemsEntityFactory()
    return XmlOptionItemsEntityFactory.instance

func jinit_XmlOptionItemsEntityFactory_0():
    jclinit_XmlOptionItemsEntityFactory()
    super.jinit_JObject_0()
    self.jfields_XmlOptionItemsEntityFactory()
    pass
    return self

func getXmlOptionItemsEntityInstance_0():
    while true:
        var jreturnN67587 = XmlOptionItemsEntity.new().jinit_XmlOptionItemsEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67587
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

