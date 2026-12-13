# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot
class_name InputRobotFactory
extends JObject

const jinterfaces_InputRobotFactory = " "
const jclassname_InputRobotFactory = "org.allbinary.input.automation.robot.InputRobotFactory"
var logUtil = null
var commonStrings = null
var hashtable = null
var helpSetListenerInterface = null
static var inputRobotFactory = null
static func jget_inputRobotFactory():
    jclinit_InputRobotFactory()
    return inputRobotFactory
static func jset_inputRobotFactory(value):
    jclinit_InputRobotFactory()
    inputRobotFactory = value
    return value

static var jclinitstate_InputRobotFactory = false
static func jclinit_InputRobotFactory():
    if jclinitstate_InputRobotFactory:
        return
    jclinitstate_InputRobotFactory = true
    inputRobotFactory = InputRobotFactory.new().jinit_InputRobotFactory_0()

func jfields_InputRobotFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.hashtable = StdUtil.getInstance_0().createHashtable_0()
    return self

static func getInstance_0():
    jclinit_InputRobotFactory()
    return InputRobotFactory.inputRobotFactory

func jinit_InputRobotFactory_0():
    jclinit_InputRobotFactory()
    super.jinit_JObject_0()
    self.jfields_InputRobotFactory()
    while true:
        var graphenv = GraphicsEnvironment.getLocalGraphicsEnvironment_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var screens = graphenv.getScreenDevices_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputRobotInterface = null
        if true:
            var i = 0
            while (i < J.jlen(screens)):
                inputRobotInterface = InputRobot.new().jinit_InputRobot_1(screens[i])
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3((J.jstrs("Adding Robot: ") + J.jstrs(inputRobotInterface.getName_0())), self, "getRobots")
                if JThrowable.any_pending and JThrowable.pending != null: break
                get_0().put_2(inputRobotInterface.getName_0(), inputRobotInterface)
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstrs("Number Of Robots: ") + J.jstr(self.hashtable.size_0())), self, "getRobots")
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.putF_3(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addListener_1(helpSetListenerInterface):
    self.helpSetListenerInterface = helpSetListenerInterface

func add_1(inputRobotInterface):
    self.logUtil.putF_3((J.jstrs("Adding InputRobotInterface: ") + J.jstrs(inputRobotInterface.getName_0())), self, "add")
    if JThrowable.any_pending and JThrowable.pending != null: return
    get_0().put_2(inputRobotInterface.getName_0(), inputRobotInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var helpSet = inputRobotInterface.getHelpSet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.helpSetListenerInterface != null):
        if (helpSet != null):
            if (not JavaHelpSetNotifier.isNotified_1(helpSet)):
                var helpSetEvent = HelpSetEvent.new().jinit_HelpSetEvent_3(self, helpSet, HelpSetEvent.HELPSET_ADDED)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.helpSetListenerInterface.helpSetAdded_1(helpSetEvent)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            self.logUtil.putF_3((J.jstrs("Null HelpSet For: ") + J.jstrs(inputRobotInterface.getName_0())), self, "add")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3("No HelpSet Listener", self, "add")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func loadLibraries_0():
    var set = get_0().keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3("Loading Libraries", self, "loadLibraries")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var nameArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(nameArray)
    if true:
        var index = 0
        while (index < size):
            var inputRobotInterface = InputRobotFactory.getInstance_0().get_1(nameArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            InputRobotFactory.loadLibrary_1(inputRobotInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func loadLibraries_1(collection):
    jclinit_InputRobotFactory()
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    logUtil.putF_3("Loading Libraries", "InputRobotFactory", "loadLibraries")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var iterator = collection.iterator_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while iterator.hasNext_0():
        InputRobotFactory.loadLibrary_1(iterator.next_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func loadLibrary_1(inputRobotInterface):
    jclinit_InputRobotFactory()
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if InterfaceUtil.isImplemented_2(J.jclassof("SecuredNativeLibraryInterface"), inputRobotInterface):
        logUtil.putF_3((J.jstrs("Loading Library: ") + J.jstrs(inputRobotInterface.getName_0())), "InputRobotFactory", "loadLibraries")
        if JThrowable.any_pending and JThrowable.pending != null: return
        var securedNativeLibraryInterface = inputRobotInterface
        securedNativeLibraryInterface.load_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func unloadLibraries_0():
    self.logUtil.putF_3("Unloading Libraries", self, "unloadLibraries")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var set = get_0().keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var inputRobotInterface = null
    var inputRobotArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(inputRobotArray)
    if true:
        var index = 0
        while (index < size):
            inputRobotInterface = get_1(inputRobotArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            if InterfaceUtil.isImplemented_2(J.jclassof("SecuredNativeLibraryInterface"), inputRobotInterface):
                self.logUtil.putF_3((J.jstrs("Unloading Library: ") + J.jstrs(inputRobotInterface.getName_0())), self, "unloadLibraries")
                if JThrowable.any_pending and JThrowable.pending != null: return
                var securedNativeLibraryInterface = inputRobotInterface
                securedNativeLibraryInterface.unload_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func get_0():
    return self.hashtable

func get_1(name):
    self.logUtil.putF_3((J.jstrs("Getting Robot: ") + J.jstrs(name)), self, "getRobots")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.hashtable.get_1(name)

