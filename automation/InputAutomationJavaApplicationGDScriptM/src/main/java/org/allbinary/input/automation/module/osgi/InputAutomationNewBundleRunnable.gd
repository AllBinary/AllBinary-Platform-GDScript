# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi
class_name InputAutomationNewBundleRunnable
extends JObject

const jinterfaces_InputAutomationNewBundleRunnable = " RunnableInterface "
const jclassname_InputAutomationNewBundleRunnable = "org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable"
var logUtil = null
var commonStrings = null
var inputAutomationBundleActivator = null
var running = false
var fileBasicArrayList = null
static var FILE = "file:"
static func jget_FILE():
    return FILE
static func jset_FILE(value):
    FILE = value
    return value
static var JAR_DIR_PROP = "org.knopflerfish.gosg.jars"
static func jget_JAR_DIR_PROP():
    return JAR_DIR_PROP
static func jset_JAR_DIR_PROP(value):
    JAR_DIR_PROP = value
    return value
static var INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH = "ia/auto"
static func jget_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH():
    return INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH
static func jset_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH(value):
    INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH = value
    return value
static var MODULES_START_LEVEL = 8
static func jget_MODULES_START_LEVEL():
    return MODULES_START_LEVEL
static func jset_MODULES_START_LEVEL(value):
    MODULES_START_LEVEL = value
    return value

func jfields_InputAutomationNewBundleRunnable():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InputAutomationNewBundleRunnable_1(inputAutomationBundleActivator):
    super.jinit_JObject_0()
    self.jfields_InputAutomationNewBundleRunnable()
    self.inputAutomationBundleActivator = inputAutomationBundleActivator
    self.fileBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setThread_1(thread):
    pass

func isRunning_0():
    return self.running

func setRunning_1(running):
    self.running = running

func updateModules_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "updateModules")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var list = findNewModules_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var bundle = null
    if true:
        var index = 0
        while (index < size):
            bundle = install_1(list.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (bundle != null):
                bundle.start_1(InputAutomationNewBundleRunnable.MODULES_START_LEVEL)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAllJarSymbolicNameHashMap_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "getAllJarSymbolicNameHashMap")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var jarFileBasicArrayList = getJarModuleFileBasicArrayList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("Jar Module Files: ") + J.jstr(jarFileBasicArrayList)), self, "getAllJarSymbolicNameHashMap")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = jarFileBasicArrayList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var file = null
    if true:
        var index = 0
        while (index < size):
            file = jarFileBasicArrayList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (not file.isDirectory_0()):
                var fileInputStream = FileInputStream.new().jinit_FileInputStream_1(file)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var jarInputStream = JarInputStream.new().jinit_JarInputStream_1(fileInputStream)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var manifest = jarInputStream.getManifest_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (manifest == null):
                    pass
                else:
                    var symbolicName = manifest.getMainAttributes_0().getValue_1(Constants.BUNDLE_SYMBOLICNAME)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if (symbolicName != null):
                        hashMap.put_2(symbolicName, URL.new().jinit_URL_1((J.jstr(InputAutomationNewBundleRunnable.FILE) + J.jstrs(file.getAbsolutePath_0()))))
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func getJarModuleFileBasicArrayList_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "getJarModuleFileBasicArrayList")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var baseJarPath = System.getProperty_1(InputAutomationNewBundleRunnable.JAR_DIR_PROP)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(baseJarPath, InputAutomationNewBundleRunnable.FILE):
        baseJarPath = J.s_substring_1(baseJarPath, J.d_length_0(InputAutomationNewBundleRunnable.FILE))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var jarFileFilter = BasicFileFilterUtil.getInstance_1(".jar")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var path = (J.jstrs(baseJarPath) + J.jstr(InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH))
    self.logUtil.putF_3((J.jstrs("Path: ") + J.jstrs(path)), self, "getJarModuleFileBasicArrayList")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var file = File.new().jinit_File_1(path)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("File: ") + J.jstrs(file.getAbsolutePath_0()))) + J.jstrs(" isDirectory: "))) + J.jstr(file.isDirectory_0())), self, "getJarModuleFileBasicArrayList")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return SubDirectory.getInstance_0().search_2(jarFileFilter, FileWrapperUtil.wrapFile_1(file))

func getInstalledJarSymbolicNameBasicArrayList_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "getInstalledJarSymbolicNameBasicArrayList")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var bundleContext = InputAutomationBundleActivator.getBundleContext_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var bundleArray = bundleContext.getBundles_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (bundleArray != null):
        self.logUtil.putF_3((J.jstrs("bundleArray: ") + J.jstr(J.jlen(bundleArray))), self, "getInputAutomationModuleServices")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < J.jlen(bundleArray)):
                var bundle = bundleArray[index]
                vector.add_1(bundle.getSymbolicName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

func isInstalled_1(symbolicName):
    self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START) + J.jstrs(symbolicName)), self, "isInstalled")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var list = getInstalledJarSymbolicNameBasicArrayList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var nextSymbolicName = null
    if true:
        var index = 0
        while (index < size):
            nextSymbolicName = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (J.s_compareTo_1(nextSymbolicName, symbolicName) == 0):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func findNewModules_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "findNewModules")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = getAllJarSymbolicNameHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("All: ") + J.jstr(hashMap)), self, "findNewModules")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var set = hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var symbolicNameArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(symbolicNameArray)
    if true:
        var index = 0
        while (index < size):
            var symbolicName = symbolicNameArray[index]
            if (not isInstalled_1(symbolicName)):
                vector.add_1(hashMap.get_1(symbolicName))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

func install_1(url):
    self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START) + J.jstr(url)), self, "install")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var bundleContext = InputAutomationBundleActivator.getBundleContext_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bundleContext.installBundle_1(J.d_toString_0(url))

func run_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(1000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while isRunning_0():
            timeHelper.setStartTimeTNT_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().ELAPSED) + J.jstr(timeHelper.getElapsedTNT_0())), self, self.commonStrings.RUN)
            if JThrowable.any_pending and JThrowable.pending != null: break
            updateModules_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

