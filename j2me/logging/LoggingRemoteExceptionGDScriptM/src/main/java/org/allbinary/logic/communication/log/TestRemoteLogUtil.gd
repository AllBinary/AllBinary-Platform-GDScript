# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name TestRemoteLogUtil
extends JObject

const jinterfaces_TestRemoteLogUtil = " "
const jclassname_TestRemoteLogUtil = "org.allbinary.logic.communication.log.TestRemoteLogUtil"
static var PATH = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
static func jget_PATH():
    return PATH
static func jset_PATH(value):
    PATH = value
    return value

func jfields_TestRemoteLogUtil():
    return self

func jinit_TestRemoteLogUtil_0():
    super.jinit_JObject_0()
    self.jfields_TestRemoteLogUtil()
    Globals.getInstance_0().init_2(getClass_0().getClassLoader_0(), TestRemoteLogUtil.PATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    logUtil.put_4(commonStrings.EXCEPTION, "Test", "TestClass", Exception.new().jinit_Exception_1("Pretend Exception"))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func main_1(args):
    TestRemoteLogUtil.new().jinit_TestRemoteLogUtil_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

