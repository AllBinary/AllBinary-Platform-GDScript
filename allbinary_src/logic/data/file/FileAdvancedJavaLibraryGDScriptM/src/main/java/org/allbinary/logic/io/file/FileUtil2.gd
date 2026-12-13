# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
class_name FileUtil2
extends JObject

const jinterfaces_FileUtil2 = " "
const jclassname_FileUtil2 = "org.allbinary.logic.io.file.FileUtil2"
var logUtil = null
var commonStrings = null
var streamUtil = null
static var instance = null
static func jget_instance():
    jclinit_FileUtil2()
    return instance
static func jset_instance(value):
    jclinit_FileUtil2()
    instance = value
    return value

static var jclinitstate_FileUtil2 = false
static func jclinit_FileUtil2():
    if jclinitstate_FileUtil2:
        return
    jclinitstate_FileUtil2 = true
    instance = FileUtil2.new().jinit_FileUtil2_0()

func jfields_FileUtil2():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.streamUtil = StreamUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_FileUtil2()
    return FileUtil2.instance

func jinit_FileUtil2_0():
    jclinit_FileUtil2()
    super.jinit_JObject_0()
    self.jfields_FileUtil2()
    pass
    return self

func loadFileAsList_3(file, max, byteArray1):
    var inputStream = null
    while true:
        inputStream = AbFileInputStream.createFromAbFile_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.ADD, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return SimpleFileUtil.getInstance_0().loadFileAsList_3(inputStream, max, byteArray1)

