# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration
class_name InputAutomationConfigurationFactory
extends JObject

const jinterfaces_InputAutomationConfigurationFactory = " "
const jclassname_InputAutomationConfigurationFactory = "org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory"
var logUtil = null
var inputAutomationConfiguration = null
static var instance = null
static func jget_instance():
    jclinit_InputAutomationConfigurationFactory()
    return instance
static func jset_instance(value):
    jclinit_InputAutomationConfigurationFactory()
    instance = value
    return value

static var jclinitstate_InputAutomationConfigurationFactory = false
static func jclinit_InputAutomationConfigurationFactory():
    if jclinitstate_InputAutomationConfigurationFactory:
        return
    jclinitstate_InputAutomationConfigurationFactory = true
    instance = InputAutomationConfigurationFactory.new().jinit_InputAutomationConfigurationFactory_0()

func jfields_InputAutomationConfigurationFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_InputAutomationConfigurationFactory()
    return InputAutomationConfigurationFactory.instance

func jinit_InputAutomationConfigurationFactory_0():
    jclinit_InputAutomationConfigurationFactory()
    super.jinit_JObject_0()
    self.jfields_InputAutomationConfigurationFactory()
    pass
    return self

func init_1(abeClientInformation):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var INPUT_AUTOMATION_CONFIGURATION = "InputAutomationConfiguration"
    var file = InputAutomationConfiguration.getFile_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if file.isFile_0():
        logUtil.putF_3("LoadingConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var jaxbContext = JAXBContext.newInstance_1(J.jclassof("InputAutomationConfiguration"))
        if JThrowable.any_pending and JThrowable.pending != null: return
        var unmarshaller = jaxbContext.createUnmarshaller_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var root = unmarshaller.unmarshal_2(StreamSource.new().jinit_StreamSource_1(FileInputStream.new().jinit_FileInputStream_1(file)), J.jclassof("InputAutomationConfiguration"))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.inputAutomationConfiguration = root.getValue_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var inputAutomationModuleConfigurationList = self.inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("isInstalled: ") + J.jstr(self.inputAutomationConfiguration.isInstalled_0()))) + J.jstrs(" inputAutomationModuleConfigurationList: "))) + J.jstr(inputAutomationModuleConfigurationList)), INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (inputAutomationModuleConfigurationList != null):
            var size = inputAutomationModuleConfigurationList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var inputAutomationModuleConfiguration = null
            if true:
                var index = 0
                while (index < size):
                    inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    inputAutomationModuleConfiguration.init_1(abeClientInformation)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        logUtil.putF_3("LoadedConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        logUtil.putF_3("New Configuration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.inputAutomationConfiguration = InputAutomationConfiguration.new().jinit_InputAutomationConfiguration_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

