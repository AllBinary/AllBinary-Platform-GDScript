# Generated Code Do Not Modify
# package bundle.input.automation.module.generic
class_name InputAutomationGenericModuleBundleActivator
extends InputAutomationModuleBundleActivator

const jinterfaces_InputAutomationGenericModuleBundleActivator = " "
const jclassname_InputAutomationGenericModuleBundleActivator = "bundle.input.automation.module.generic.InputAutomationGenericModuleBundleActivator"

func jfields_InputAutomationGenericModuleBundleActivator():
    return self

func jinit_InputAutomationGenericModuleBundleActivator_0():
    super.jinit_InputAutomationModuleBundleActivator_0()
    self.jfields_InputAutomationGenericModuleBundleActivator()
    pass
    return self

func init_0():
    var inputAutomationGenericModuleServiceFactory = InputAutomationGenericModuleServiceFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setInputAutomationModuleInterface_1(inputAutomationGenericModuleServiceFactory.getInputAutomationModuleInterfaceArray_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setServiceFactory_1(inputAutomationGenericModuleServiceFactory)
    if JThrowable.any_pending and JThrowable.pending != null: return

