# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions
class_name PermissionItemsEntityFactory
extends JObject

const jinterfaces_PermissionItemsEntityFactory = " "
const jclassname_PermissionItemsEntityFactory = "org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_PermissionItemsEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_PermissionItemsEntityFactory()
    instance = value
    return value

static var jclinitstate_PermissionItemsEntityFactory = false
static func jclinit_PermissionItemsEntityFactory():
    if jclinitstate_PermissionItemsEntityFactory:
        return
    jclinitstate_PermissionItemsEntityFactory = true
    instance = PermissionItemsEntityFactory.new().jinit_PermissionItemsEntityFactory_0()

func jfields_PermissionItemsEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_PermissionItemsEntityFactory()
    return PermissionItemsEntityFactory.instance

func jinit_PermissionItemsEntityFactory_0():
    jclinit_PermissionItemsEntityFactory()
    super.jinit_JObject_0()
    self.jfields_PermissionItemsEntityFactory()
    pass
    return self

static func getPermissionItemsEntityInstance_0():
    jclinit_PermissionItemsEntityFactory()
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67637 = PermissionItemsEntity.new().jinit_PermissionItemsEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67637
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            logUtil.put_4(commonStrings.EXCEPTION, "PermissionItemsEntityFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

