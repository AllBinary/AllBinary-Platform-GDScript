# Generated Code Do Not Modify
# package org.allbinary.bundle.logic.system.loader
class_name CryptService
extends JObject

const jinterfaces_CryptService = " "
const jclassname_CryptService = "org.allbinary.bundle.logic.system.loader.CryptService"
var logUtil = null
var commonStrings = null
var abCryptUtil = null

func jfields_CryptService():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.abCryptUtil = AbCryptUtil.getInstance_0()
    return self

func jinit_CryptService_0():
    super.jinit_JObject_0()
    self.jfields_CryptService()
    Globals.getInstance_0().init_2(getClass_0().getClassLoader_0(), "./")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstrs("Set Globals: ") + J.jstrs(URLGLOBALS.getWebappPath_0())), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getDecryptedInputStream_3(abeClientInformation, name, inputStream):
    while true:
        var key = AbKeys.getInstance_0().getKey_2(abeClientInformation, name)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var decrypted = self.abCryptUtil.decrypt_2(inputStream, key)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68680 = ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(decrypted)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68680
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        showLicenseDialog_2(abeClientInformation, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        showLicenseDialog_2(abeClientInformation, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func showLicenseDialog_2(abeClientInformation, e):
    while true:
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicTextJDialog = BasicTextJDialog.new().jinit_BasicTextJDialog_1(e.getMessage_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        while true:
            var abeLicenseInterface = AbeLicenseInterfaceFactory.getInstance_0().getLicenseInstance_1(abeClientInformation)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if not J.jsame(abeLicenseInterface, AbeNoLicense.getInstance_0()):
                if abeLicenseInterface.isValid_0():
                    basicTextJDialog.setText_1("Subscription Invalid")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
            var e2 = JThrowable.take()
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e2)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        basicTextJDialog.addCloseListener_1(ExitCloseListener.new().jinit_ExitCloseListener_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        basicTextJDialog.setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e3 = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e3)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

