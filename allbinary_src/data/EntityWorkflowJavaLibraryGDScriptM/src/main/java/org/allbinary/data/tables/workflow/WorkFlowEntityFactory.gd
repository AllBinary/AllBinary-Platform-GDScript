# Generated Code Do Not Modify
# package org.allbinary.data.tables.workflow
class_name WorkFlowEntityFactory
extends JObject

const jinterfaces_WorkFlowEntityFactory = " "
const jclassname_WorkFlowEntityFactory = "org.allbinary.data.tables.workflow.WorkFlowEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_WorkFlowEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_WorkFlowEntityFactory()
    instance = value
    return value

static var jclinitstate_WorkFlowEntityFactory = false
static func jclinit_WorkFlowEntityFactory():
    if jclinitstate_WorkFlowEntityFactory:
        return
    jclinitstate_WorkFlowEntityFactory = true
    instance = WorkFlowEntityFactory.new().jinit_WorkFlowEntityFactory_0()

func jfields_WorkFlowEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_WorkFlowEntityFactory()
    return WorkFlowEntityFactory.instance

func jinit_WorkFlowEntityFactory_0():
    jclinit_WorkFlowEntityFactory()
    super.jinit_JObject_0()
    self.jfields_WorkFlowEntityFactory()
    pass
    return self

func create2_0():
    while true:
        var jreturnN67559 = WorkFlowEntity.new().jinit_WorkFlowEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67559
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

