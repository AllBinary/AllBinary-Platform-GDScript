# Generated Code Do Not Modify
# package org.allbinary.data.tables.log
class_name LogTableEntityFactory
extends JObject

const jinterfaces_LogTableEntityFactory = " "
const jclassname_LogTableEntityFactory = "org.allbinary.data.tables.log.LogTableEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_LogTableEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_LogTableEntityFactory()
    instance = value
    return value

static var jclinitstate_LogTableEntityFactory = false
static func jclinit_LogTableEntityFactory():
    if jclinitstate_LogTableEntityFactory:
        return
    jclinitstate_LogTableEntityFactory = true
    instance = LogTableEntityFactory.new().jinit_LogTableEntityFactory_0()

func jfields_LogTableEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_LogTableEntityFactory()
    return LogTableEntityFactory.instance

func jinit_LogTableEntityFactory_0():
    jclinit_LogTableEntityFactory()
    super.jinit_JObject_0()
    self.jfields_LogTableEntityFactory()
    pass
    return self

func getLogTableEntityInstance_0():
    while true:
        var jreturnN67567 = LogTableEntity.new().jinit_LogTableEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67567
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

