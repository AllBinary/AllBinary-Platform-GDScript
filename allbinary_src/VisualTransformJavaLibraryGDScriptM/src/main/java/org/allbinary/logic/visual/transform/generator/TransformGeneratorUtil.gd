# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.generator
class_name TransformGeneratorUtil
extends JObject

const jinterfaces_TransformGeneratorUtil = " "
const jclassname_TransformGeneratorUtil = "org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TransformGeneratorUtil()
    return instance
static func jset_instance(value):
    jclinit_TransformGeneratorUtil()
    instance = value
    return value

static var jclinitstate_TransformGeneratorUtil = false
static func jclinit_TransformGeneratorUtil():
    if jclinitstate_TransformGeneratorUtil:
        return
    jclinitstate_TransformGeneratorUtil = true
    instance = TransformGeneratorUtil.new().jinit_TransformGeneratorUtil_0()

func jfields_TransformGeneratorUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransformGeneratorUtil()
    return TransformGeneratorUtil.instance

func jinit_TransformGeneratorUtil_0():
    jclinit_TransformGeneratorUtil()
    super.jinit_JObject_0()
    self.jfields_TransformGeneratorUtil()
    pass
    return self

func generate_3_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface(abeClientInformation, transformInfoInterface, ownerTransformInfoInterface):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Generating View: ") + J.jstrs(transformInfoInterface.getName_0())), self, "generate()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var componentInterface = TransformFactory.getInstance_0().getInstance_3(abeClientInformation, transformInfoInterface.getName_0(), ownerTransformInfoInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = componentInterface.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var httpTransformInfoInterface = componentInterface.getTransformInfoInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputOutputTypeData = InputOutputTypeData.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_indexOf_1(result, "<HTML>") >= 0):
            httpTransformInfoInterface.getPropertiesHashMap_0().put_2(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            httpTransformInfoInterface.getPropertiesHashMap_0().put_2(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT_FRAGMENT)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        StoreFileGenerator.new().jinit_StoreFileGenerator_1(componentInterface.getTransformInfoInterface_0()).process_1(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to generate a view", self, "generate()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func generate_3_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface(abeClientInformation, transformInfoDomNode, ownerTransformInfoInterface):
    generate_3_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface(abeClientInformation, transformInfoDomNode.getTransformInfoInterface_0(), ownerTransformInfoInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

