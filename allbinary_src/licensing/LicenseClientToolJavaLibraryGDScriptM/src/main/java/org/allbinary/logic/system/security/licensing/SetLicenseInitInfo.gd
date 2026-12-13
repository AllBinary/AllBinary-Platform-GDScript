# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name SetLicenseInitInfo
extends JObject

const jinterfaces_SetLicenseInitInfo = " "
const jclassname_SetLicenseInitInfo = "org.allbinary.logic.system.security.licensing.SetLicenseInitInfo"
var vector = null
static var stdinput = null
static func jget_stdinput():
    jclinit_SetLicenseInitInfo()
    return stdinput
static func jset_stdinput(value):
    jclinit_SetLicenseInitInfo()
    stdinput = value
    return value

static var jclinitstate_SetLicenseInitInfo = false
static func jclinit_SetLicenseInitInfo():
    if jclinitstate_SetLicenseInitInfo:
        return
    jclinitstate_SetLicenseInitInfo = true
    stdinput = BufferedReader.new().jinit_BufferedReader_1(InputStreamReader.new().jinit_InputStreamReader_1(System.in_))

func jfields_SetLicenseInitInfo():
    self.vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_SetLicenseInitInfo_1(options):
    jclinit_SetLicenseInitInfo()
    super.jinit_JObject_0()
    self.jfields_SetLicenseInitInfo()
    LicenseInitInfoUtil.getInstance_0().setFilePath_1((J.jstr(PrintLicenseInitInfo.PATH) + J.jstrs(PATH_GLOBALS.getInstance_0().INIT_PATH)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 1
        while (index < J.jlen(options)):
            self.vector.add_1(options[index])
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getLicenseInitInfo_0():
    var licenseInitInfoUtil = LicenseInitInfoUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if FileFactory.getInstance_0().isFile_1(licenseInitInfoUtil.INITFILENAME):
        return licenseInitInfoUtil.read_0()
    else:
        return LicenseInitInfo.new().jinit_LicenseInitInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func createNewLicenseInitInfo_1(licenceServerVector):
    while true:
        if (licenceServerVector == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("null BasicArrayList Passed - Just Make Empty if you want"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var licenseInitInfo = getLicenseInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        System.out.println_1("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")
        if JThrowable.any_pending and JThrowable.pending != null: break
        licenseInitInfo.clearServers_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var file = File.new().jinit_File_1((J.jstr(PrintLicenseInitInfo.PATH) + J.jstrs("licenseservers.txt")))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var reader = FileReader.new().jinit_FileReader_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var lineNumberReader = LineNumberReader.new().jinit_LineNumberReader_1(reader)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while lineNumberReader.ready_0():
            licenseInitInfo.addServer_1(lineNumberReader.readLine_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        LicenseInitInfoUtil.getInstance_0().write_1(licenseInitInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        LicenseInitInfoUtil.getInstance_0().read_0()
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
    jclinit_SetLicenseInitInfo()
    var initInfo = SetLicenseInitInfo.new().jinit_SetLicenseInitInfo_1(args)
    if JThrowable.any_pending and JThrowable.pending != null: return
    initInfo.createNewLicenseInitInfo_1(BasicArrayListD.new().jinit_BasicArrayListD_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

