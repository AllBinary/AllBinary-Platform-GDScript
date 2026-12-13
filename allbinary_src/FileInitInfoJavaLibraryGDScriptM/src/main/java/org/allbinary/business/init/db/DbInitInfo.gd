# Generated Code Do Not Modify
# package org.allbinary.business.init.db
class_name DbInitInfo
extends DbConnectionInfo

const jinterfaces_DbInitInfo = " "
const jclassname_DbInitInfo = "org.allbinary.business.init.db.DbInitInfo"
var commonStrings = null
var directory = null
var httpData = null
var GET_URL = "getUrl"
var PACKAGE = null
var initFileName = null
var hasRead = false

func jfields_DbInitInfo():
    self.commonStrings = CommonStrings.getInstance_0()
    self.directory = Directory.getInstance_0()
    self.httpData = HttpData.getInstance_0()
    self.PACKAGE = FREEBLISKET_PATH_GLOBALS.getInstance_0().DBINITPATH
    return self

func jinit_DbInitInfo_2(initFileName, read):
    super.jinit_DbConnectionInfo_0()
    self.jfields_DbInitInfo()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.initFileName = initFileName
    if read:
        updateIfNeeded_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        setHasRead_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getUrl_0():
    var url = super.getUrl_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
        PreLogUtil.put_3((J.jstrs(self.httpData.URL_LABEL) + J.jstrs(url)), self, self.GET_URL)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return url

func write_0():
    var PATH = AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstrs(self.PACKAGE)), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.directory.create_1(PATH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var FILEABPATH = AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstrs(self.PACKAGE)), self.initFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var newFile = AbFile.createAbFileFromAbPath_1(FILEABPATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        newFile.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var dataOutputStream = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(newFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while true:
            var cryptedJdbcDriver = J.s_getBytes_0(WeakCrypt.new().jinit_WeakCrypt_1(1).encrypt_1(getJdbcDriver_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var cryptedName = J.s_getBytes_0(WeakCrypt.new().jinit_WeakCrypt_1(2).encrypt_1(getName_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var cryptedUserName = J.s_getBytes_0(WeakCrypt.new().jinit_WeakCrypt_1(3).encrypt_1(getUserName_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var cryptedPassword = J.s_getBytes_0(WeakCrypt.new().jinit_WeakCrypt_1(4).encrypt_1(getPassword_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var cryptedSchema = J.s_getBytes_0(WeakCrypt.new().jinit_WeakCrypt_1(5).encrypt_1(getSchema_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var cryptedServer = J.s_getBytes_0(WeakCrypt.new().jinit_WeakCrypt_1(6).encrypt_1(getServer_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var cryptedPort = J.s_getBytes_0(WeakCrypt.new().jinit_WeakCrypt_1(7).encrypt_1(getPort_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(cryptedJdbcDriver))
            if JThrowable.any_pending and JThrowable.pending != null: break
            dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(cryptedName))
            if JThrowable.any_pending and JThrowable.pending != null: break
            dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(cryptedUserName))
            if JThrowable.any_pending and JThrowable.pending != null: break
            dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(cryptedPassword))
            if JThrowable.any_pending and JThrowable.pending != null: break
            dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(cryptedSchema))
            if JThrowable.any_pending and JThrowable.pending != null: break
            dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(cryptedServer))
            if JThrowable.any_pending and JThrowable.pending != null: break
            dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(cryptedPort))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.hasRead = false
            break
        if true:
            StreamUtil.getInstance_0().close_1(dataOutputStream)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4((J.jstrs("Failed Write: ") + J.jstrs(J.d_toString_0(FILEABPATH))), self, "write", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func load_0():
    var FILEABPATH = AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstrs(self.PACKAGE)), self.initFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var file = AbFile.createAbFileFromAbPath_1(FILEABPATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if file.isFile_0():
            var iFile = AbFileInputStream.createFromAbFile_1(file)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var iData = AbDataInputStream.new().jinit_AbDataInputStream_1(iFile)
            if JThrowable.any_pending and JThrowable.pending != null: break
            while true:
                var decryptedJdbcDriver = J.jnewstring(DatabaseEncoder.decode_1(iData.readUTF_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var decryptedName = J.jnewstring(DatabaseEncoder.decode_1(iData.readUTF_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var decryptedUserName = J.jnewstring(DatabaseEncoder.decode_1(iData.readUTF_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var decryptedPassword = J.jnewstring(DatabaseEncoder.decode_1(iData.readUTF_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var decryptedSchema = J.jnewstring(DatabaseEncoder.decode_1(iData.readUTF_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var decryptedServer = J.jnewstring(DatabaseEncoder.decode_1(iData.readUTF_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var decryptedPort = J.jnewstring(DatabaseEncoder.decode_1(iData.readUTF_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                setJdbcDriver_1(WeakCrypt.new().jinit_WeakCrypt_1(1).decrypt_1(decryptedJdbcDriver))
                if JThrowable.any_pending and JThrowable.pending != null: break
                setName_1(WeakCrypt.new().jinit_WeakCrypt_1(2).decrypt_1(decryptedName))
                if JThrowable.any_pending and JThrowable.pending != null: break
                setUserName_1(WeakCrypt.new().jinit_WeakCrypt_1(3).decrypt_1(decryptedUserName))
                if JThrowable.any_pending and JThrowable.pending != null: break
                setPassword_1(WeakCrypt.new().jinit_WeakCrypt_1(4).decrypt_1(decryptedPassword))
                if JThrowable.any_pending and JThrowable.pending != null: break
                setSchema_1(WeakCrypt.new().jinit_WeakCrypt_1(5).decrypt_1(decryptedSchema))
                if JThrowable.any_pending and JThrowable.pending != null: break
                setServer_1(WeakCrypt.new().jinit_WeakCrypt_1(6).decrypt_1(decryptedServer))
                if JThrowable.any_pending and JThrowable.pending != null: break
                setPort_1(WeakCrypt.new().jinit_WeakCrypt_1(7).decrypt_1(decryptedPort))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var stringUtil = StringUtil.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if true:
                StreamUtil.getInstance_0().close_1(iData)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.hasRead = false
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
                PreLogUtil.put_3((J.jstrs("Not a File - Failed Loading: ") + J.jstrs(J.d_toString_0(FILEABPATH))), self, self.commonStrings.LOAD)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4((J.jstrs("Failed Loading: ") + J.jstrs(J.d_toString_0(FILEABPATH))), self, self.commonStrings.LOAD, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setHasRead_1(value):
    self.hasRead = value

func updateIfNeeded_0():
    while true:
        if (not self.hasRead):
            self.hasRead = true
            load_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADERERROR):
            PreLogUtil.putOE_4(self.commonStrings.EXCEPTION, self, "updateIfNeeded", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getName_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
        PreLogUtil.put_3((J.jstrs("Name: ") + J.jstrs(super.getName_0())), self, "getName")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return super.getName_0()

func getUserName_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRELOADER):
        PreLogUtil.put_3((J.jstrs("Name: ") + J.jstr(super.getUserName_0())), self, "getUserName")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return super.getUserName_0()

func getPassword_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return super.getPassword_0()

func getSchema_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return super.getSchema_0()

func getServer_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return super.getServer_0()

func getPort_0():
    updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return super.getPort_0()

