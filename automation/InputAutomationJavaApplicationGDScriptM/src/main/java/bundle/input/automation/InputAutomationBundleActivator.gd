# Generated Code Do Not Modify
# package bundle.input.automation
class_name InputAutomationBundleActivator
extends JObject

const jinterfaces_InputAutomationBundleActivator = " BundleActivator InputAutomationBundleActivatorListenerInterface "
const jclassname_InputAutomationBundleActivator = "bundle.input.automation.InputAutomationBundleActivator"
var logUtil = null
var commonStrings = null
static var moduleManagementThread = null
static func jget_moduleManagementThread():
    return moduleManagementThread
static func jset_moduleManagementThread(value):
    moduleManagementThread = value
    return value
static var bundleContext = null
static func jget_bundleContext():
    return bundleContext
static func jset_bundleContext(value):
    bundleContext = value
    return value

func jfields_InputAutomationBundleActivator():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InputAutomationBundleActivator_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationBundleActivator()
    return self

static func getBundleContext_0():
    return InputAutomationBundleActivator.bundleContext

func start_1(bundleContext):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.START)
        if JThrowable.any_pending and JThrowable.pending != null: break
        InputAutomationBundleActivator.bundleContext = bundleContext
        InputAutomationBundleActivator.moduleManagementThread = JThread.new().jinit_JThread_1(InputAutomationNewBundleRunnable.new().jinit_InputAutomationNewBundleRunnable_1(self))
        if JThrowable.any_pending and JThrowable.pending != null: break
        InputAutomationBundleActivator.moduleManagementThread.start_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        InputAutomationJFrame.create_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.START, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func registerAsService_0():
    OSGIActivatorUtil.registerAsService_3(InputAutomationBundleActivator.getBundleContext_0(), InputAutomationServiceFactory.getInstance_0(), J.jclassof("InputAutomationConfigurationModuleChangeListener").getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    OSGIActivatorUtil.registerAsService_3(InputAutomationBundleActivator.getBundleContext_0(), InputAutomationServiceFactory.getInstance_0(), J.jclassof("InputAutomationRobotChangeListener").getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func useServices_0():
    InputAutomationRobotServiceConsumer.new().jinit_InputAutomationRobotServiceConsumer_1(InputAutomationBundleActivator.getBundleContext_0()).process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    InputAutomationModuleServiceConsumer.new().jinit_InputAutomationModuleServiceConsumer_1(InputAutomationBundleActivator.getBundleContext_0()).process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func stop_1(context):
    self.logUtil.putF_3(self.commonStrings.START, self, "stop")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (InputAutomationJFrame.getInstance_0() != null):
        InputAutomationJFrame.destroy_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3("Nothing to stop", self, "stop")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

