# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.configuration
class_name InputAutomationModuleConfigurations
extends JObject

const jinterfaces_InputAutomationModuleConfigurations = " "
const jclassname_InputAutomationModuleConfigurations = "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations"
var logUtil = null
var hashMap = null

func jfields_InputAutomationModuleConfigurations():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_File(abeClientInformation, file):
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleConfigurations()
    setHashMap_1(HashMap.new().jinit_HashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var bytes = J.jnewarray(100000, 0)
    var idFile = FileInputStream.new().jinit_FileInputStream_1(file)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var length = idFile.read_1(bytes)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var data = J.jnewstring(bytes)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var endIndex = J.s_lastIndexOf_1(data, 62)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var document = DomDocumentHelper.create_1(J.s_substring_2(data, 0, (((int(endIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nodeList = document.getElementsByTagName_1(NewInputAutomationModulesData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (nodeList.getLength_0() > 0):
        var nameNodeList = document.getElementsByTagName_1(InputAutomationModuleData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3((J.jstrs("Number Of Module(s) Specified: ") + J.jstr(nameNodeList.getLength_0())), self, "Contructor")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            var index = 0
            while (index < nameNodeList.getLength_0()):
                var node = nameNodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                add_1(InputAutomationModuleConfiguration.new().jinit_InputAutomationModuleConfiguration_2(abeClientInformation, node))
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_Document(abeClientInformation, document):
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleConfigurations()
    setHashMap_1(HashMap.new().jinit_HashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nameNodeList = document.getElementsByTagName_1(InputAutomationModuleData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstrs("Number Of Module(s) Specified: ") + J.jstr(nameNodeList.getLength_0())), self, "Contructor")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < nameNodeList.getLength_0()):
            var node = nameNodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            add_1(InputAutomationModuleConfiguration.new().jinit_InputAutomationModuleConfiguration_2(abeClientInformation, node))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_InputAutomationModuleConfigurations_1(inputAutomationModuleConfigurationList):
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleConfigurations()
    setHashMap_1(HashMap.new().jinit_HashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = inputAutomationModuleConfigurationList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var inputAutomationModuleConfiguration = null
    if true:
        var index = 0
        while (index < size):
            inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            add_1(inputAutomationModuleConfiguration)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_InputAutomationModuleConfigurations_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleConfigurations()
    setHashMap_1(HashMap.new().jinit_HashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func add_1(inputAutomationModuleConfiguration):
    getHashMap_0().put_2(inputAutomationModuleConfiguration.getClassName_0(), inputAutomationModuleConfiguration)
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(inputAutomationModuleConfiguration):
    getHashMap_0().remove_1(inputAutomationModuleConfiguration.getClassName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getHashMap_0():
    return self.hashMap

func setHashMap_1(hashMap):
    self.hashMap = hashMap

