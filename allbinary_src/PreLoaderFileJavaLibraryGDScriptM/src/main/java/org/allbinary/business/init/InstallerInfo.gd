# Generated Code Do Not Modify
# package org.allbinary.business.init
class_name InstallerInfo
extends JObject

const jinterfaces_InstallerInfo = " "
const jclassname_InstallerInfo = "org.allbinary.business.init.InstallerInfo"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_InstallerInfo()
    return instance
static func jset_instance(value):
    jclinit_InstallerInfo()
    instance = value
    return value
static var INITFILENAME = "installerdata.dat"
static func jget_INITFILENAME():
    jclinit_InstallerInfo()
    return INITFILENAME
static func jset_INITFILENAME(value):
    jclinit_InstallerInfo()
    INITFILENAME = value
    return value
static var PACKAGE = null
static func jget_PACKAGE():
    jclinit_InstallerInfo()
    return PACKAGE
static func jset_PACKAGE(value):
    jclinit_InstallerInfo()
    PACKAGE = value
    return value
static var userName = null
static func jget_userName():
    jclinit_InstallerInfo()
    return userName
static func jset_userName(value):
    jclinit_InstallerInfo()
    userName = value
    return value
static var password = null
static func jget_password():
    jclinit_InstallerInfo()
    return password
static func jset_password(value):
    jclinit_InstallerInfo()
    password = value
    return value
static var hasRead = false
static func jget_hasRead():
    jclinit_InstallerInfo()
    return hasRead
static func jset_hasRead(value):
    jclinit_InstallerInfo()
    hasRead = value
    return value

static var jclinitstate_InstallerInfo = false
static func jclinit_InstallerInfo():
    if jclinitstate_InstallerInfo:
        return
    jclinitstate_InstallerInfo = true
    instance = InstallerInfo.new().jinit_InstallerInfo_0()
    PACKAGE = PATH_GLOBALS.getInstance_0().INIT_PATH
    userName = StringUtil.getInstance_0().EMPTY_STRING
    password = StringUtil.getInstance_0().EMPTY_STRING

func jfields_InstallerInfo():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InstallerInfo_0():
    jclinit_InstallerInfo()
    super.jinit_JObject_0()
    self.jfields_InstallerInfo()
    pass
    return self

func write_0():
    var FILEABPATH = AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(InstallerInfo.PACKAGE)), InstallerInfo.INITFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var newFile = AbFile.createAbFileFromAbPath_1(FILEABPATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        newFile.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var dataOutputStream = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(newFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var cryptedUserName = J.s_getBytes_0(WeakCrypt.new().jinit_WeakCrypt_1(1).encrypt_1(getUserName_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var cryptedPassword = J.s_getBytes_0(WeakCrypt.new().jinit_WeakCrypt_1(2).encrypt_1(getPassword_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(cryptedUserName))
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(cryptedPassword))
        if JThrowable.any_pending and JThrowable.pending != null: break
        InstallerInfo.hasRead = false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            self.logUtil.putF_3("Failed", self, "write")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func read_0():
    var FILEABPATH = AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(InstallerInfo.PACKAGE)), InstallerInfo.INITFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var file = AbFile.createAbFileFromAbPath_1(FILEABPATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if file.isFile_0():
            var iFile = AbFileLocalInputStream.new().jinit_AbFileLocalInputStream_1(file)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var iData = AbDataInputStream.new().jinit_AbDataInputStream_1(iFile)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var decryptedUserName = J.jnewstring(DatabaseEncoder.decode_1(iData.readUTF_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var decryptedPassword = J.jnewstring(DatabaseEncoder.decode_1(iData.readUTF_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            setUserName_1(WeakCrypt.new().jinit_WeakCrypt_1(1).decrypt_1(decryptedUserName))
            if JThrowable.any_pending and JThrowable.pending != null: break
            setPassword_1(WeakCrypt.new().jinit_WeakCrypt_1(2).decrypt_1(decryptedPassword))
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
                self.logUtil.putF_3((J.jstrs("Not a File - Failed Loading: ") + J.jstrs(J.d_toString_0(FILEABPATH))), self, "read")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            self.logUtil.putF_3("Failed", self, "read")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func setHasRead_1(value):
    jclinit_InstallerInfo()
    InstallerInfo.hasRead = value

func setUserName_1(userName):
    InstallerInfo.userName = userName

func setPassword_1(password):
    InstallerInfo.password = password

func updateIfNeeded_0():
    if (not InstallerInfo.hasRead):
        InstallerInfo.hasRead = true
        read_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if ((InstallerInfo.userName == null) or (InstallerInfo.password == null)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
                self.logUtil.putF_3("Failed", self, "updateIfNeeded")
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getUserName_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return InstallerInfo.userName

func getPassword_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return InstallerInfo.password

func isValid_2(userName, password):
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((((InstallerInfo.userName != null) and (J.s_compareTo_1(InstallerInfo.userName, userName) == 0)) and (InstallerInfo.password != null)) and (J.s_compareTo_1(InstallerInfo.password, password) == 0)):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

