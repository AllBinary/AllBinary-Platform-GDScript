# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
class_name UserConfigurationInterfaceFactory
extends JObject

const jinterfaces_UserConfigurationInterfaceFactory = " "
const jclassname_UserConfigurationInterfaceFactory = "org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory"
static var configurationName = "DefaultUserConfiguration"
static func jget_configurationName():
    return configurationName
static func jset_configurationName(value):
    configurationName = value
    return value

func jfields_UserConfigurationInterfaceFactory():
    return self

func jinit_UserConfigurationInterfaceFactory_0():
    super.jinit_JObject_0()
    self.jfields_UserConfigurationInterfaceFactory()
    pass
    return self

static func getInstance_1_Document(document):
    var configurationNode = DomSearchHelper.getNode_2(UserConfigurationData.NAME, document.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return UserConfigurationView.new().jinit_UserConfigurationView_1(configurationNode).getUserConfigurationInterface_0()

static func getInstance_1_UserRole(userRole):
    var abPath = AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(FREEBLISKET_PATH_GLOBALS.getInstance_0().USERCONFIGURATIONPATH)), (J.jstrs((J.jstrs((J.jstr(UserConfigurationInterfaceFactory.configurationName) + J.jstrs(J.d_toString_0(userRole)))) + J.jstrs(AbPathData.getInstance_0().EXTENSION_SEP))) + J.jstr(UserConfigurationData.UNCRYPTED_EXTENSION)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var documentString = CryptFileReader.new().jinit_CryptFileReader_2(UserConfigurationData.UNCRYPTED_EXTENSION, UserConfigurationData.ENCRYPTED_EXTENSION).get_1(abPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var document = DomDocumentHelper.create_1(documentString)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return UserConfigurationInterfaceFactory.getInstance_1_Document(document)

static func getInstance_0():
    return UserConfiguration.new().jinit_UserConfiguration_0()

