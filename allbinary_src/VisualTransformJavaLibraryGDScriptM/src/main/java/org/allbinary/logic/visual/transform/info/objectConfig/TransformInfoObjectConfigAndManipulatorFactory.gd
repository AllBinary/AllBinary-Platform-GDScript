# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
class_name TransformInfoObjectConfigAndManipulatorFactory
extends TransformInfoObjectConfigAndManipulatorFactoryBase

const jinterfaces_TransformInfoObjectConfigAndManipulatorFactory = " "
const jclassname_TransformInfoObjectConfigAndManipulatorFactory = "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TransformInfoObjectConfigAndManipulatorFactory()
    return instance
static func jset_instance(value):
    jclinit_TransformInfoObjectConfigAndManipulatorFactory()
    instance = value
    return value

static var jclinitstate_TransformInfoObjectConfigAndManipulatorFactory = false
static func jclinit_TransformInfoObjectConfigAndManipulatorFactory():
    if jclinitstate_TransformInfoObjectConfigAndManipulatorFactory:
        return
    jclinitstate_TransformInfoObjectConfigAndManipulatorFactory = true
    instance = TransformInfoObjectConfigAndManipulatorFactory.new().jinit_TransformInfoObjectConfigAndManipulatorFactory_0()

func jfields_TransformInfoObjectConfigAndManipulatorFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransformInfoObjectConfigAndManipulatorFactory()
    return TransformInfoObjectConfigAndManipulatorFactory.instance

func jinit_TransformInfoObjectConfigAndManipulatorFactory_0():
    jclinit_TransformInfoObjectConfigAndManipulatorFactory()
    super.jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0()
    self.jfields_TransformInfoObjectConfigAndManipulatorFactory()
    pass
    return self

func getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(abeClientInformation, transformInfoInterface, objectConfigFileAbPath):
    while true:
        var data = CryptFileReader.new().jinit_CryptFileReader_2(TransformInfoObjectConfigData.getInstance_0().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(objectConfigFileAbPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68451 = getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(abeClientInformation, transformInfoInterface, DomDocumentHelper.create_1(data))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68451
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Could Not Load Object Config", TransformInfoObjectConfigAndManipulatorFactory.getInstance_0(), self.commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_2(abeClientInformation, transformInfoInterface):
    while true:
        var stringValidationUtil = StringValidationUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((transformInfoInterface != null) and (not stringValidationUtil.isEmpty_1(transformInfoInterface.getStoreName_0()))):
            var jreturnN68971 = GenericStoreTransformInfoObjectConfig.new().jinit_GenericStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN68971
        else:
            var jreturnN68925 = TransformInfoObjectConfig.new().jinit_TransformInfoObjectConfig_1(transformInfoInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN68925
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed To Get Instance: "
        if (transformInfoInterface != null):
            error = (J.jstrs(error) + J.jstrs(transformInfoInterface.getName_0()))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory.getInstance_0(), self.commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document(abeClientInformation, transformInfoInterface, document):
    while true:
        var stringValidationUtil = StringValidationUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((transformInfoInterface != null) and (not stringValidationUtil.isEmpty_1(transformInfoInterface.getStoreName_0()))):
            var jreturnN69570 = GenericStoreTransformInfoObjectConfig.new().jinit_GenericStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN69570
        else:
            var jreturnN69516 = TransformInfoObjectConfig.new().jinit_TransformInfoObjectConfig_2(transformInfoInterface, document)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN69516
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed To Get Instance: "
        if (transformInfoInterface != null):
            error = (J.jstrs(error) + J.jstrs(transformInfoInterface.getName_0()))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory.getInstance_0(), "getInstance(document)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

