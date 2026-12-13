# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
class_name FileLockUtil
extends JObject

const jinterfaces_FileLockUtil = " "
const jclassname_FileLockUtil = "org.allbinary.logic.io.file.FileLockUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_FileLockUtil()
    return instance
static func jset_instance(value):
    jclinit_FileLockUtil()
    instance = value
    return value

static var jclinitstate_FileLockUtil = false
static func jclinit_FileLockUtil():
    if jclinitstate_FileLockUtil:
        return
    jclinitstate_FileLockUtil = true
    instance = FileLockUtil.new().jinit_FileLockUtil_0()

func jfields_FileLockUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_FileLockUtil()
    return FileLockUtil.instance

func jinit_FileLockUtil_0():
    jclinit_FileLockUtil()
    super.jinit_JObject_0()
    self.jfields_FileLockUtil()
    pass
    return self

func getAll_2(vector, isReturnOnFailure):
    var fileLockVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var file = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var fileLock = getLock_1_AbFile(file)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (fileLock != null):
                self.logUtil.putF_3((J.jstrs("File Lock Obtained: ") + J.jstrs(file.getAbsolutePath_0())), self, "getAll")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                fileLockVector.add_1(fileLock)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            elif isReturnOnFailure:
                self.logUtil.putF_3((J.jstrs("Total Locks Obtained: ") + J.jstr(fileLockVector.size_0())), self, "getAll")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                return fileLockVector
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("Total Locks Obtained: ") + J.jstr(fileLockVector.size_0())), self, "getAll")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return fileLockVector

func getAllPossible_1(vector):
    return getAll_2(vector, false)

func getAllOrNone_1(vector):
    var fileLockVector = getAll_2(vector, true)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (vector.size_0() != fileLockVector.size_0()):
        return BasicArrayListD.new().jinit_BasicArrayListD_0()
    else:
        return fileLockVector
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getLock_1_AbFile(file):
    while true:
        var jreturnN69011 = getLock_1_AbFileOutputStream(AbFileOutputStream.createFromAbFileAppend_2(file, true))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69011
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Exception returns null", self, "getLock", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if true:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getLock_1_AbFileOutputStream(fileOutputStream):
    while true:
        var fileLock = getLock_1_AbFile(fileOutputStream.getChannel_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return fileLock
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Exception returns null", self, "getLock", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if true:
        self.logUtil.putF_3("Finally - Closing FileOutputStream", self, "getLock")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        StreamUtil.getInstance_0().close_1(fileOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getLock_1_FileChannel(fileChannel):
    while true:
        var fileLock = fileChannel.tryLock_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return fileLock
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Exception returns null", self, "getLock", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if true:
        self.logUtil.putF_3("Finally - Closing FileChannel", self, "getLock")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        fileChannel.close_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

