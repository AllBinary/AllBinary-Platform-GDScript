# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.campaign.internal
class_name AdvertisementCampaignInternalEntityFactory
extends JObject

const jinterfaces_AdvertisementCampaignInternalEntityFactory = " "
const jclassname_AdvertisementCampaignInternalEntityFactory = "org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityFactory"
static var CLASSNAME = "org.allbinary.data.tables.AdvertisementCampaignEntity"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value

func jfields_AdvertisementCampaignInternalEntityFactory():
    return self

func jinit_AdvertisementCampaignInternalEntityFactory_0():
    super.jinit_JObject_0()
    self.jfields_AdvertisementCampaignInternalEntityFactory()
    pass
    return self

static func getInstance_0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67511 = AdvertisementCampaignInternalEntity.new().jinit_AdvertisementCampaignInternalEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67511
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, "AdvertisementCampaignEntityFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

