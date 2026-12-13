# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi
class_name InputAutomationModuleBundleActivator
extends JObject

const jinterfaces_InputAutomationModuleBundleActivator = " BundleActivator "
const jclassname_InputAutomationModuleBundleActivator = "org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator"
var logUtil = null
var commonStrings = null
var inputAutomationModuleInterface = null
var serviceFactory = null

func jfields_InputAutomationModuleBundleActivator():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InputAutomationModuleBundleActivator_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleBundleActivator()
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func getInputAutomationConfigurationModuleChangeListener_1(context):
    var serviceReference = context.getServiceReference_1(J.jclassof("InputAutomationConfigurationModuleChangeListener").getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (serviceReference != null):
        var inputAutomationConfigurationModuleChangeListener = context.getService_1(serviceReference)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (inputAutomationConfigurationModuleChangeListener == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("No Service For ServiceReference"))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return inputAutomationConfigurationModuleChangeListener
    else:
        self.logUtil.putF_3((J.jstrs("No ServiceReference: ") + J.jstrs(J.jclassof("InputAutomationConfigurationModuleChangeListener").getName_0())), self, "addModules")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addModules_1(context):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "addModules")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputAutomationConfigurationModuleChangeListener = getInputAutomationConfigurationModuleChangeListener_1(context)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (inputAutomationConfigurationModuleChangeListener != null):
            if true:
                var index = 0
                while (index < J.jlen(getInputAutomationModuleInterface_0())):
                    var inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil.getChangeEvent_1(getInputAutomationModuleInterface_0()[index])
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    inputAutomationConfigurationModuleChangeListener.onAdd_1(inputAutomationConfigurationModuleChangeEvent)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.putF_3(self.commonStrings.EXCEPTION, self, "addModules")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func registerAsService_1(bundleContext):
    OSGIActivatorUtil.registerAsService_3(bundleContext, getServiceFactory_0(), J.jclassof("InputAutomationModuleServiceInterface").getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeModules_1(context):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "removeModules")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputAutomationConfigurationModuleChangeListener = getInputAutomationConfigurationModuleChangeListener_1(context)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (inputAutomationConfigurationModuleChangeListener != null):
            if true:
                var index = 0
                while (index < J.jlen(getInputAutomationModuleInterface_0())):
                    var inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil.getChangeEvent_1(getInputAutomationModuleInterface_0()[index])
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    inputAutomationConfigurationModuleChangeListener.onRemove_1(inputAutomationConfigurationModuleChangeEvent)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.putF_3(self.commonStrings.EXCEPTION, self, "removeModules")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func start_1(context):
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addModules_1(context)
    if JThrowable.any_pending and JThrowable.pending != null: return
    registerAsService_1(context)
    if JThrowable.any_pending and JThrowable.pending != null: return

func stop_1(context):
    self.logUtil.putF_3(self.commonStrings.START, self, "stop")
    if JThrowable.any_pending and JThrowable.pending != null: return
    removeModules_1(context)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getInputAutomationModuleInterface_0():
    return self.inputAutomationModuleInterface

func setInputAutomationModuleInterface_1(inputAutomationModuleInterface):
    self.inputAutomationModuleInterface = inputAutomationModuleInterface

func getServiceFactory_0():
    return self.serviceFactory

func setServiceFactory_1(serviceObject):
    self.serviceFactory = serviceObject

