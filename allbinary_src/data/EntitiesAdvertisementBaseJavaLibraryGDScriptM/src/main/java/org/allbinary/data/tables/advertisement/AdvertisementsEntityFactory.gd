# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement
class_name AdvertisementsEntityFactory
extends JObject

const jinterfaces_AdvertisementsEntityFactory = " "
const jclassname_AdvertisementsEntityFactory = "org.allbinary.data.tables.advertisement.AdvertisementsEntityFactory"
static var CLASSNAME = "org.allbinary.data.tables.AdvertisementEntity"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value

func jfields_AdvertisementsEntityFactory():
    return self

func jinit_AdvertisementsEntityFactory_0():
    super.jinit_JObject_0()
    self.jfields_AdvertisementsEntityFactory()
    pass
    return self

static func getInstance_0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67501 = AdvertisementsEntity.new().jinit_AdvertisementsEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67501
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, "AdvertisementEntityFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

