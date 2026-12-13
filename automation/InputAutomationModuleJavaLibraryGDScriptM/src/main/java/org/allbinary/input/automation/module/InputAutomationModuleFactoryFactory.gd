# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
class_name InputAutomationModuleFactoryFactory
extends JObject

const jinterfaces_InputAutomationModuleFactoryFactory = " "
const jclassname_InputAutomationModuleFactoryFactory = "org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory"
var logUtil = null
var hashMap = null
var defaultListModelHelper = null
var helpSetListenerInterface = null

func jfields_InputAutomationModuleFactoryFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InputAutomationModuleFactoryFactory_2(inputAutomationModuleConfigurations, helpSetListenerInterface):
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleFactoryFactory()
    self.helpSetListenerInterface = helpSetListenerInterface
    self.defaultListModelHelper = DefaultListModelHelper.new().jinit_DefaultListModelHelper_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var collection = inputAutomationModuleConfigurations.getHashMap_0().values_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var iterator = collection.iterator_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var inputAutomationModuleConfiguration = null
    while iterator.hasNext_0():
        inputAutomationModuleConfiguration = iterator.next_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        add_1(inputAutomationModuleConfiguration)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.defaultListModelHelper.initDefaultModelList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Loaded ") + J.jstr(self.hashMap.size_0()))) + J.jstrs("/"))) + J.jstr(self.defaultListModelHelper.getListModel_0().getSize_0()))) + J.jstrs(" Input Automation Modules")), self, "Contructor")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func add_1(inputAutomationModuleConfiguration):
    var inputAutomationModuleInterface = inputAutomationModuleConfiguration.getInputAutomationModuleInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.hashMap.put_2(inputAutomationModuleConfiguration.getName_0(), inputAutomationModuleInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.defaultListModelHelper.add_1(inputAutomationModuleConfiguration.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var helpSet = inputAutomationModuleInterface.getHelpSet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not JavaHelpSetNotifier.isNotified_1(helpSet)):
        var helpSetEvent = HelpSetEvent.new().jinit_HelpSetEvent_3(self, helpSet, HelpSetEvent.HELPSET_ADDED)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.helpSetListenerInterface.helpSetAdded_1(helpSetEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getListModel_0():
    return self.defaultListModelHelper.getListModel_0()

func getInstance_1(moduleName):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("Getting Module: ") + J.jstrs(moduleName)), self, commonStrings.GET_INSTANCE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var inputAutomationModuleFactoryInterface = self.hashMap.get_1(moduleName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (inputAutomationModuleFactoryInterface == null):
        self.logUtil.putF_3((J.jstrs((J.jstrs("Module: ") + J.jstrs(moduleName))) + J.jstrs(" was null")), self, commonStrings.GET_INSTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return inputAutomationModuleFactoryInterface

