# Generated Code Do Not Modify
# package org.allbinary.java.runtime.process.git
class_name GitProcessHelper
extends JObject

const jinterfaces_GitProcessHelper = " "
const jclassname_GitProcessHelper = "org.allbinary.java.runtime.process.git.GitProcessHelper"
var trackedStrings = null
static var instance = null
static func jget_instance():
    jclinit_GitProcessHelper()
    return instance
static func jset_instance(value):
    jclinit_GitProcessHelper()
    instance = value
    return value

static var jclinitstate_GitProcessHelper = false
static func jclinit_GitProcessHelper():
    if jclinitstate_GitProcessHelper:
        return
    jclinitstate_GitProcessHelper = true
    instance = GitProcessHelper.new().jinit_GitProcessHelper_0()

func jfields_GitProcessHelper():
    self.trackedStrings = TrackedStrings.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GitProcessHelper()
    return GitProcessHelper.instance

func jinit_GitProcessHelper_0():
    jclinit_GitProcessHelper()
    super.jinit_JObject_0()
    self.jfields_GitProcessHelper()
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var THIS_IS_SLOW = "This is slow consider path exclusion instead"
    logUtil.putF_3(THIS_IS_SLOW, self, commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func trackedFiles_2(rootAsString, pathspec):
    return trackedFiles_3(rootAsString, pathspec, ".java")

func trackedFiles_3(rootAsString, pathspec, suffix):
    var process = ProcessBuilder.new().jinit_ProcessBuilder_7(self.trackedStrings.GIT_COMMAND, self.trackedStrings.CHANGE_DIRECTORY_OPTION, rootAsString, self.trackedStrings.LIST_FILES_COMMAND, self.trackedStrings.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, self.trackedStrings.PATHSPEC_SEPARATOR, pathspec).redirectError_1(ProcessBuilder.Redirect.INHERIT).start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var output = process.getInputStream_0().readAllBytes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var exitCode = process.waitFor_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (exitCode != 0):
        JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("git ls-files failed for ").append_1(rootAsString).append_1(" with exit code ").appendint_1(exitCode))))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var files = ArrayList.new().jinit_ArrayList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var start = 0
    var relativePath = null
    if true:
        var index = 0
        while (index < J.jlen(output)):
            if (output[index] == 0):
                relativePath = J.jnewstring(output, start, (((int(index - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), StandardCharsets.UTF_8)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if J.s_endsWith_1(relativePath, suffix):
                    files.add_1(relativePath)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                start = (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return files

func isTracked_1(file):
    while true:
        var nativeFile = AbFileNativeUtil.get_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var parentFile = nativeFile.getParentFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var process = ProcessBuilder.new().jinit_ProcessBuilder_7(self.trackedStrings.GIT_COMMAND, self.trackedStrings.CHANGE_DIRECTORY_OPTION, parentFile.getPath_0(), self.trackedStrings.LIST_FILES_COMMAND, self.trackedStrings.ERROR_UNMATCH_OPTION, self.trackedStrings.PATHSPEC_SEPARATOR, nativeFile.getName_0()).redirectErrorStream_1(true).start_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        process.getInputStream_0().readAllBytes_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN85851 = (process.waitFor_0() == 0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN85851
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

