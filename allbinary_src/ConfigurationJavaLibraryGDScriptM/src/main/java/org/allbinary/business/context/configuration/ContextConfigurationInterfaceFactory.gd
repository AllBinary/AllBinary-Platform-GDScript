# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
class_name ContextConfigurationInterfaceFactory
extends JObject

const jinterfaces_ContextConfigurationInterfaceFactory = " "
const jclassname_ContextConfigurationInterfaceFactory = "org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory"
static var instance = null
static func jget_instance():
    jclinit_ContextConfigurationInterfaceFactory()
    return instance
static func jset_instance(value):
    jclinit_ContextConfigurationInterfaceFactory()
    instance = value
    return value

static var jclinitstate_ContextConfigurationInterfaceFactory = false
static func jclinit_ContextConfigurationInterfaceFactory():
    if jclinitstate_ContextConfigurationInterfaceFactory:
        return
    jclinitstate_ContextConfigurationInterfaceFactory = true
    instance = ContextConfigurationInterfaceFactory.new().jinit_ContextConfigurationInterfaceFactory_0()

func jfields_ContextConfigurationInterfaceFactory():
    return self

static func getInstance_0():
    jclinit_ContextConfigurationInterfaceFactory()
    return ContextConfigurationInterfaceFactory.instance

func jinit_ContextConfigurationInterfaceFactory_0():
    jclinit_ContextConfigurationInterfaceFactory()
    super.jinit_JObject_0()
    self.jfields_ContextConfigurationInterfaceFactory()
    pass
    return self

func getInstance_1_Document(document):
    var contextConfigurationData = ContextConfigurationData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var contextConfigurationNode = DomSearchHelper.getNode_2(contextConfigurationData.NAME, document.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return ContextConfigurationView.new().jinit_ContextConfigurationView_1(contextConfigurationNode).getContextConfigurationInterface_0()

func getInstance_1_String(contextName):
    var abPath = ContextConfigurationPathUtil.getAbPath_1(contextName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var contextConfigurationData = ContextConfigurationData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var documentString = CryptFileReader.new().jinit_CryptFileReader_2(contextConfigurationData.UNCRYPTED_EXTENSION, contextConfigurationData.ENCRYPTED_EXTENSION).get_1(abPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var document = DomDocumentHelper.create_1(documentString)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return getInstance_1_Document(document)

