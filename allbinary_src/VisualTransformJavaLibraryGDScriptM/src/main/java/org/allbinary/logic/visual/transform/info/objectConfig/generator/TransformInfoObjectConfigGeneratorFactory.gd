# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig.generator
class_name TransformInfoObjectConfigGeneratorFactory
extends JObject

const jinterfaces_TransformInfoObjectConfigGeneratorFactory = " TransformInfoObjectConfigGeneratorFactoryInterface "
const jclassname_TransformInfoObjectConfigGeneratorFactory = "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TransformInfoObjectConfigGeneratorFactory()
    return instance
static func jset_instance(value):
    jclinit_TransformInfoObjectConfigGeneratorFactory()
    instance = value
    return value

static var jclinitstate_TransformInfoObjectConfigGeneratorFactory = false
static func jclinit_TransformInfoObjectConfigGeneratorFactory():
    if jclinitstate_TransformInfoObjectConfigGeneratorFactory:
        return
    jclinitstate_TransformInfoObjectConfigGeneratorFactory = true
    instance = TransformInfoObjectConfigGeneratorFactory.new().jinit_TransformInfoObjectConfigGeneratorFactory_0()

func jfields_TransformInfoObjectConfigGeneratorFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransformInfoObjectConfigGeneratorFactory()
    return TransformInfoObjectConfigGeneratorFactory.instance

func jinit_TransformInfoObjectConfigGeneratorFactory_0():
    jclinit_TransformInfoObjectConfigGeneratorFactory()
    super.jinit_JObject_0()
    self.jfields_TransformInfoObjectConfigGeneratorFactory()
    pass
    return self

func getInstance_1(transformInfoInterface):
    var type = transformInfoInterface.getObjectConfigInterface_0().getOutputTypeName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3((J.jstrs("Generating Instance for type: ") + J.jstrs(type)), self, commonStrings.GET_INSTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (((type == null) or (J.s_compareTo_1(type, InputOutputTypeData.getInstance_0().RESPONSE) == 0)) or transformInfoInterface.isChild_0()):
        return BasicGenerator.new().jinit_BasicGenerator_0()
    elif (J.s_compareTo_1(type, InputOutputTypeData.getInstance_0().FILE) == 0):
        return StoreFileGenerator.new().jinit_StoreFileGenerator_1(transformInfoInterface)
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("No Such TransformInfoObjectConfigGenerator Type"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

