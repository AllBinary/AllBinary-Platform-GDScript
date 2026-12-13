# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name PrintLicenseInitInfo
extends JObject

const jinterfaces_PrintLicenseInitInfo = " "
const jclassname_PrintLicenseInitInfo = "org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo"
static var PATH = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
static func jget_PATH():
    return PATH
static func jset_PATH(value):
    PATH = value
    return value

func jfields_PrintLicenseInitInfo():
    return self

func jinit_PrintLicenseInitInfo_1(options):
    super.jinit_JObject_0()
    self.jfields_PrintLicenseInitInfo()
    LicenseInitInfoUtil.getInstance_0().setFilePath_1((J.jstr(PrintLicenseInitInfo.PATH) + J.jstrs(PATH_GLOBALS.getInstance_0().INIT_PATH)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getLicenseInitInfo_0():
    var licenseInitInfoUtil = LicenseInitInfoUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if FileFactory.getInstance_0().isFile_1(licenseInitInfoUtil.getFilePath_0()):
        return licenseInitInfoUtil.read_0()
    else:
        System.out.println_1((J.jstrs("No Licence File at: ") + J.jstrs(licenseInitInfoUtil.getFilePath_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return LicenseInitInfo.new().jinit_LicenseInitInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func printInitInfo_0():
    while true:
        var licenseInitInfo = getLicenseInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        System.out.println_1((J.jstrs("License ID: ") + J.jstrs(licenseInitInfo.getLicenseId_0())))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var list = licenseInitInfo.getServerList_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = list.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                System.out.println_1((J.jstrs("Lic Serv: ") + J.jstr(list.get_1(index))))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        System.out.print_1((J.jstrs("Error: ") + J.jstr(e)))
        if JThrowable.any_pending and JThrowable.pending != null: return
        e.printStackTrace_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func main_1(args):
    var initInfo = PrintLicenseInitInfo.new().jinit_PrintLicenseInitInfo_1(args)
    if JThrowable.any_pending and JThrowable.pending != null: return
    initInfo.printInitInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

