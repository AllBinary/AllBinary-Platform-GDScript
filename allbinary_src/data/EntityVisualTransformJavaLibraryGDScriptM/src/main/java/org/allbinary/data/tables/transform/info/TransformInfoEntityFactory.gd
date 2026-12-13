# Generated Code Do Not Modify
# package org.allbinary.data.tables.transform.info
class_name TransformInfoEntityFactory
extends JObject

const jinterfaces_TransformInfoEntityFactory = " "
const jclassname_TransformInfoEntityFactory = "org.allbinary.data.tables.transform.info.TransformInfoEntityFactory"

func jfields_TransformInfoEntityFactory():
    return self

func jinit_TransformInfoEntityFactory_0():
    super.jinit_JObject_0()
    self.jfields_TransformInfoEntityFactory()
    pass
    return self

static func getInstance_3(transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67603 = TransformInfoEntity.new().jinit_TransformInfoEntity_3(transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67603
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            logUtil.put_4(commonStrings.EXCEPTION, "TransformInfoEntityFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

