# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name LicenseClientAndServerTest
extends JObject

const jinterfaces_LicenseClientAndServerTest = " "
const jclassname_LicenseClientAndServerTest = "org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest"
var logUtil = null
var vector = null

func jfields_LicenseClientAndServerTest():
    self.logUtil = LogUtil.getInstance_0()
    self.vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_LicenseClientAndServerTest_1(options):
    super.jinit_JObject_0()
    self.jfields_LicenseClientAndServerTest()
    LicenseInitInfoUtil.getInstance_0().setFilePath_1((J.jstr(PrintLicenseInitInfo.PATH) + J.jstrs(PATH_GLOBALS.getInstance_0().INIT_PATH)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 1
        while (index < J.jlen(options)):
            self.vector.add_1(options[index])
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (J.jlen(options) < 2):
        var file = File.new().jinit_File_1((J.jstr(PrintLicenseInitInfo.PATH) + J.jstrs("testlicenseservers.txt")))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var reader = FileReader.new().jinit_FileReader_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var lineNumberReader = LineNumberReader.new().jinit_LineNumberReader_1(reader)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        while lineNumberReader.ready_0():
            self.vector.add_1(lineNumberReader.readLine_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func test_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var TESTING = "Testing with new licence:<br/>"
        var PROCESSING = "Processing: <br/>"
        var END = "<br/>End<br/>"
        var RESULT = "Test Result: "
        var size = self.vector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                stringBuffer.append_1(TESTING)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var serverName = self.vector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                while true:
                    var licenseInitInfo = LicenseInitInfo.new().jinit_LicenseInitInfo_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    licenseInitInfo.addServer_1(serverName)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    LicenseInitInfoUtil.getInstance_0().write_1(licenseInitInfo)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var abeClientInformation = AbeClientInformationInterfaceFactory.getInstance_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var xmlRpcAbeLicenseClient = XmlRpcAbeLicenseRetrievalClient.new().jinit_XmlRpcAbeLicenseRetrievalClient_1(abeClientInformation)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var abeLicenseInterface = xmlRpcAbeLicenseClient.get_1(null)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (abeLicenseInterface != null):
                        stringBuffer.append_1(PROCESSING)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(J.d_toString_0(abeLicenseInterface))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(END)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3((J.jstrs(RESULT) + J.jstrs(J.d_toString_0(stringBuffer))), self, "test")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.delete_2(0, stringBuffer.length_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    break
                if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                    var e = JThrowable.take()
                    list.add_1(serverName)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.put_4((J.jstrs("Test Error: ") + J.jstrs(J.d_toString_0(stringBuffer))), self, "test", e)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Total Servers Failed: ") + J.jstr(list.size_0()))) + J.jstrs(" Failed Servers: "))) + J.jstrs(J.d_toString_0(list))), self, "test")
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs("Test Error: ") + J.jstrs(J.d_toString_0(stringBuffer))), self, "test", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func main_1(args):
    while true:
        var licensingTest = LicenseClientAndServerTest.new().jinit_LicenseClientAndServerTest_1(args)
        if JThrowable.any_pending and JThrowable.pending != null: break
        licensingTest.test_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        logUtil.put_4(CommonStrings.getInstance_0().EXCEPTION, "main()", "main()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

