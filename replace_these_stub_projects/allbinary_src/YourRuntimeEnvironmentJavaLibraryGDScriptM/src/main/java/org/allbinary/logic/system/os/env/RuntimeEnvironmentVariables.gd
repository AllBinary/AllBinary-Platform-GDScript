# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.env
class_name RuntimeEnvironmentVariables
extends JObject

const jinterfaces_RuntimeEnvironmentVariables = " "
const jclassname_RuntimeEnvironmentVariables = "org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables"
var logUtil = null
var commonStrings = null

func jfields_RuntimeEnvironmentVariables():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_RuntimeEnvironmentVariables_0():
    super.jinit_JObject_0()
    self.jfields_RuntimeEnvironmentVariables()
    pass
    return self

func getTest1_0():
    return System.getProperty_1("java.java.home")

func getVariable_1(var_):
    var environmentVariables = get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return environmentVariables.getProperty_1(var_)

func get_0():
    while true:
        var process = null
        var environmentVariables = Properties.new().jinit_Properties_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var operatingSystemInterface = OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var osName = operatingSystemInterface.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var linuxCommand = "env"
        var windowsCommand = "cmd.exe /c set"
        var solarisCommand = linuxCommand
        var operatingSystems = OperatingSystems.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_compareTo_1(osName, operatingSystems.LINUX) == 0):
            process = Runtime.getRuntime_0().exec_1(linuxCommand)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.s_indexOf_1(osName, operatingSystems.WINDOWS) >= 0):
            process = Runtime.getRuntime_0().exec_1(windowsCommand)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.s_compareTo_1(osName, operatingSystems.SOLARIS) == 0):
            process = Runtime.getRuntime_0().exec_1(solarisCommand)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_0())
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var processInputStreamReader = InputStreamReader.new().jinit_InputStreamReader_1(process.getInputStream_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var bufferedReader = BufferedReader.new().jinit_BufferedReader_1(processInputStreamReader)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyValuePair = [null]
        while true:
            keyValuePair[0] = bufferedReader.readLine_0()
            if not (((keyValuePair[0]) != null)): break
            var index = J.s_indexOf_1(keyValuePair[0], 61)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var key = J.s_substring_2(keyValuePair[0], 0, index)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var value = J.s_substring_1(keyValuePair[0], (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
            environmentVariables.put_2(key, value)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return environmentVariables
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "get()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getTempDir_0():
    while true:
        var jreturnN69567 = System.getProperty_1("java.io.tmpdir")
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69567
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getTempDir()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getLibraryPath_0():
    while true:
        var jreturnN69804 = System.getProperty_1("java.library.path")
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69804
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getLibraryPath()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getClassPath_0():
    while true:
        var jreturnN70041 = System.getProperty_1("java.class.path")
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70041
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getClassPath()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func updateLibraryPath_1(libPath):
    while true:
        var existingPath = getLibraryPath_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        System.setProperty_2("java.library.path", (J.jstrs((J.jstrs(libPath) + J.jstrs(":"))) + J.jstrs(existingPath)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "updateLibraryPath()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getUserHome_0():
    while true:
        var jreturnN70596 = System.getProperty_1("user.home")
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70596
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getUserHome()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getUserDir_0():
    while true:
        var jreturnN70833 = System.getProperty_1("user.dir")
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70833
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getUserDir()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func set_0():
    while true:
        pass
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "get()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setVariable_2(var_, val):
    while true:
        var process = null
        var operatingSystemInterface = OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var operatingSystems = OperatingSystems.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var osName = operatingSystemInterface.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var windowsCommand = (J.jstrs((J.jstrs((J.jstrs("cmd.exe /c set") + J.jstrs(var_))) + J.jstrs("="))) + J.jstrs(val))
        if (J.s_compareTo_1(osName, operatingSystems.LINUX) == 0):
            JThrowable.jraise(Exception.new().jinit_Exception_0())
            break
        elif (J.s_indexOf_1(osName, operatingSystems.WINDOWS) >= 0):
            process = Runtime.getRuntime_0().exec_1(windowsCommand)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.s_compareTo_1(osName, operatingSystems.SOLARIS) == 0):
            JThrowable.jraise(Exception.new().jinit_Exception_0())
            break
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_0())
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setVariable()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

