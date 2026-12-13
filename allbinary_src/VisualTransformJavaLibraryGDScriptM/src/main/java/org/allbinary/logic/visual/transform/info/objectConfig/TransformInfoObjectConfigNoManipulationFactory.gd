# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
class_name TransformInfoObjectConfigNoManipulationFactory
extends JObject

const jinterfaces_TransformInfoObjectConfigNoManipulationFactory = " "
const jclassname_TransformInfoObjectConfigNoManipulationFactory = "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TransformInfoObjectConfigNoManipulationFactory()
    return instance
static func jset_instance(value):
    jclinit_TransformInfoObjectConfigNoManipulationFactory()
    instance = value
    return value

static var jclinitstate_TransformInfoObjectConfigNoManipulationFactory = false
static func jclinit_TransformInfoObjectConfigNoManipulationFactory():
    if jclinitstate_TransformInfoObjectConfigNoManipulationFactory:
        return
    jclinitstate_TransformInfoObjectConfigNoManipulationFactory = true
    instance = TransformInfoObjectConfigNoManipulationFactory.new().jinit_TransformInfoObjectConfigNoManipulationFactory_0()

func jfields_TransformInfoObjectConfigNoManipulationFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransformInfoObjectConfigNoManipulationFactory()
    return TransformInfoObjectConfigNoManipulationFactory.instance

func jinit_TransformInfoObjectConfigNoManipulationFactory_0():
    jclinit_TransformInfoObjectConfigNoManipulationFactory()
    super.jinit_JObject_0()
    self.jfields_TransformInfoObjectConfigNoManipulationFactory()
    pass
    return self

func getInstance_2(transformInfoInterface, objectConfigFileAbPath):
    while true:
        var transformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var data = CryptFileReader.new().jinit_CryptFileReader_2(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(objectConfigFileAbPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68205 = TransformInfoObjectConfig.new().jinit_TransformInfoObjectConfig_2(transformInfoInterface, DomDocumentHelper.create_1(data))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68205
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Could Not Load Object Config", self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

