# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.sales
class_name AffiliateSalesEntityFactory
extends JObject

const jinterfaces_AffiliateSalesEntityFactory = " "
const jclassname_AffiliateSalesEntityFactory = "org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntityFactory"
static var CLASSNAME = "org.allbinary.data.tables.AffiliatesSalesEntity"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value

func jfields_AffiliateSalesEntityFactory():
    return self

func jinit_AffiliateSalesEntityFactory_0():
    super.jinit_JObject_0()
    self.jfields_AffiliateSalesEntityFactory()
    pass
    return self

static func getInstance_0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67506 = AffiliateSalesEntity.new().jinit_AffiliateSalesEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67506
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, "AffiliateEntityFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

