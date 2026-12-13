# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.quoterequest
class_name QuoteRequestEntityFactory
extends JObject

const jinterfaces_QuoteRequestEntityFactory = " "
const jclassname_QuoteRequestEntityFactory = "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_QuoteRequestEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_QuoteRequestEntityFactory()
    instance = value
    return value

static var jclinitstate_QuoteRequestEntityFactory = false
static func jclinit_QuoteRequestEntityFactory():
    if jclinitstate_QuoteRequestEntityFactory:
        return
    jclinitstate_QuoteRequestEntityFactory = true
    instance = QuoteRequestEntityFactory.new().jinit_QuoteRequestEntityFactory_0()

func jfields_QuoteRequestEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_QuoteRequestEntityFactory()
    return QuoteRequestEntityFactory.instance

func jinit_QuoteRequestEntityFactory_0():
    jclinit_QuoteRequestEntityFactory()
    super.jinit_JObject_0()
    self.jfields_QuoteRequestEntityFactory()
    pass
    return self

func getQuoteRequestEntityInstance_0():
    while true:
        var jreturnN67572 = QuoteRequestEntity.new().jinit_QuoteRequestEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67572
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

