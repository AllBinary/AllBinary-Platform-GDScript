# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi
class_name InputAutomationRobotBundleActivator
extends JObject

const jinterfaces_InputAutomationRobotBundleActivator = " BundleActivator "
const jclassname_InputAutomationRobotBundleActivator = "org.allbinary.input.automation.robot.osgi.InputAutomationRobotBundleActivator"
var logUtil = null
var commonStrings = null
var inputRobotInterface = null
var serviceFactory = null

func jfields_InputAutomationRobotBundleActivator():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InputAutomationRobotBundleActivator_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationRobotBundleActivator()
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func registerAsService_1(bundleContext):
    OSGIActivatorUtil.registerAsService_3(bundleContext, getServiceFactory_0(), J.jclassof("InputAutomationRobotServiceInterface").getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getInputAutomationRobotChangeListener_1(context):
    var serviceReference = context.getServiceReference_1(J.jclassof("InputAutomationRobotChangeListener").getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (serviceReference != null):
        var inputAutomationRobotChangeListener = context.getService_1(serviceReference)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (inputAutomationRobotChangeListener == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("No Service For ServiceReference"))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return inputAutomationRobotChangeListener
    else:
        self.logUtil.putF_3((J.jstrs("No ServiceReference: ") + J.jstrs(J.jclassof("InputAutomationRobotChangeListener").getName_0())), self, "getInputAutomationRobotChangeListener")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addRobots_1(context):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "addRobots")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputAutomationRobotChangeListener = getInputAutomationRobotChangeListener_1(context)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (inputAutomationRobotChangeListener != null):
            if true:
                var index = 0
                while (index < J.jlen(getInputRobotInterface_0())):
                    var inputAutomationRobotChangeEvent = InputAutomationRobotUtil.getChangeEvent_1(getInputRobotInterface_0()[index])
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    inputAutomationRobotChangeListener.onAdd_1(inputAutomationRobotChangeEvent)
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

func removeRobots_1(context):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "removeRobots")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputAutomationRobotChangeListener = getInputAutomationRobotChangeListener_1(context)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (inputAutomationRobotChangeListener != null):
            if true:
                var index = 0
                while (index < J.jlen(getInputRobotInterface_0())):
                    var inputAutomationRobotChangeEvent = InputAutomationRobotUtil.getChangeEvent_1(getInputRobotInterface_0()[index])
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    inputAutomationRobotChangeListener.onRemove_1(inputAutomationRobotChangeEvent)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.putF_3(self.commonStrings.EXCEPTION, self, "removeRobots")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func start_1(context):
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addRobots_1(context)
    if JThrowable.any_pending and JThrowable.pending != null: return
    registerAsService_1(context)
    if JThrowable.any_pending and JThrowable.pending != null: return

func stop_1(context):
    self.logUtil.putF_3("Stop", self, self.commonStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return
    removeRobots_1(context)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getServiceFactory_0():
    return self.serviceFactory

func setServiceFactory_1(serviceObject):
    self.serviceFactory = serviceObject

func getInputRobotInterface_0():
    return self.inputRobotInterface

func setInputRobotInterface_1(inputRobotInterface):
    self.inputRobotInterface = inputRobotInterface

