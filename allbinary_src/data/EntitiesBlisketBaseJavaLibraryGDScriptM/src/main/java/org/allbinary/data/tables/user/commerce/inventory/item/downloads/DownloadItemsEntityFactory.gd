# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads
class_name DownloadItemsEntityFactory
extends JObject

const jinterfaces_DownloadItemsEntityFactory = " "
const jclassname_DownloadItemsEntityFactory = "org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_DownloadItemsEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_DownloadItemsEntityFactory()
    instance = value
    return value

static var jclinitstate_DownloadItemsEntityFactory = false
static func jclinit_DownloadItemsEntityFactory():
    if jclinitstate_DownloadItemsEntityFactory:
        return
    jclinitstate_DownloadItemsEntityFactory = true
    instance = DownloadItemsEntityFactory.new().jinit_DownloadItemsEntityFactory_0()

func jfields_DownloadItemsEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_DownloadItemsEntityFactory()
    return DownloadItemsEntityFactory.instance

func jinit_DownloadItemsEntityFactory_0():
    jclinit_DownloadItemsEntityFactory()
    super.jinit_JObject_0()
    self.jfields_DownloadItemsEntityFactory()
    pass
    return self

func getDownloadItemsEntityInstance_0():
    while true:
        var jreturnN67587 = DownloadItemsEntity.new().jinit_DownloadItemsEntity_0()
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

