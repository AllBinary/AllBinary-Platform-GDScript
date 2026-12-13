# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.registration
class_name RegistrationConfiguration
extends JObject

const jinterfaces_RegistrationConfiguration = " "
const jclassname_RegistrationConfiguration = "org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration"
var logUtil = null
var registrationCode = "No Registration Code"
var NAME = "registrationid"
var FILE = "Registration.dat"
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_RegistrationConfiguration()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_RegistrationConfiguration()
    SINGLETON = value
    return value

static var jclinitstate_RegistrationConfiguration = false
static func jclinit_RegistrationConfiguration():
    if jclinitstate_RegistrationConfiguration:
        return
    jclinitstate_RegistrationConfiguration = true
    SINGLETON = RegistrationConfiguration.new().jinit_RegistrationConfiguration_0()

func jfields_RegistrationConfiguration():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_RegistrationConfiguration_0():
    jclinit_RegistrationConfiguration()
    super.jinit_JObject_0()
    self.jfields_RegistrationConfiguration()
    while true:
        if FileFactory.getInstance_0().isFile_1(self.FILE):
            read_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            write_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_0():
    jclinit_RegistrationConfiguration()
    return RegistrationConfiguration.SINGLETON

func read_0():
    var fileInputStreamFactory = FileStreamFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fileInputStream = fileInputStreamFactory.getFileInputStreamInstance_2(StringUtil.getInstance_0().EMPTY_STRING, self.FILE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var dataInputStream = DataInputStream.new().jinit_DataInputStream_1(fileInputStream)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setRegistrationCode_1(dataInputStream.readUTF_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Read Configuration: ").append_1(toString_0())), self, "read")
    if JThrowable.any_pending and JThrowable.pending != null: return

func write_0():
    var dataOutputStream = null
    while true:
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Write Configuration: ").append_1(toString_0())), self, "write")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileInputStreamFactory = FileStreamFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance_2(StringUtil.getInstance_0().EMPTY_STRING, self.FILE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream = AbDataOutputStream.new().jinit_AbDataOutputStream_1(fileOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.writeUTF_1(getRegistrationCode_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if true:
        StreamUtil.getInstance_0().close_1(dataOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Registration Code: ").append_1(getRegistrationCode_0()))

func setRegistrationCode_1(registrationCode):
    self.registrationCode = registrationCode

func getRegistrationCode_0():
    return self.registrationCode

