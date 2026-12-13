# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.areas
class_name AdvertisementAreasEntityFactory
extends JObject

const jinterfaces_AdvertisementAreasEntityFactory = " "
const jclassname_AdvertisementAreasEntityFactory = "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityFactory"
static var CLASSNAME = "org.allbinary.data.tables.AdvertisementEntity"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value

func jfields_AdvertisementAreasEntityFactory():
    return self

func jinit_AdvertisementAreasEntityFactory_0():
    super.jinit_JObject_0()
    self.jfields_AdvertisementAreasEntityFactory()
    pass
    return self

static func getInstance_0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67506 = AdvertisementAreasEntity.new().jinit_AdvertisementAreasEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67506
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, "AdvertisementAreasEntityFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

