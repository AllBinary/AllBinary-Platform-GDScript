# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.android
class_name AndroidHardware
extends JObject

const jinterfaces_AndroidHardware = " HardwareInterface "
const jclassname_AndroidHardware = "org.allbinary.logic.system.hardware.android.AndroidHardware"
var logUtil = null
var commonStrings = null
var componentInterfaceVector = null
var PROC_BUS_INPUT_DIRECTORY = "/proc/bus/input/"
var DEVICES = null
var MINHARDWARE = 3

func jfields_AndroidHardware():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.componentInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.DEVICES = (J.jstrs(self.PROC_BUS_INPUT_DIRECTORY) + J.jstrs("devices/"))
    return self

func jinit_AndroidHardware_0():
    super.jinit_JObject_0()
    self.jfields_AndroidHardware()
    init_1(self.DEVICES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = self.componentInterfaceVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (size < self.MINHARDWARE):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Not Enough Data For A Valid License On Linux"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(filePath):
    var lineNumberReader = NullCloseable.jget_NULL_CLOSEABLE()
    while true:
        lineNumberReader = get_1(filePath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs("Hardware Data: ") + J.jstrs(toString_0())), self, self.commonStrings.INIT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if true:
        if (lineNumberReader != null):
            lineNumberReader.close_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func get_1(filePath):
    self.componentInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pciFile = FileReader.new().jinit_FileReader_1(filePath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var lineNumberReader = LineNumberReader.new().jinit_LineNumberReader_1(pciFile)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3("File Found", self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nextLine = lineNumberReader.readLine_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while (nextLine != null):
        nextLine = lineNumberReader.readLine_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.componentInterfaceVector.add_1(UnknownHardware.new().jinit_UnknownHardware_1(nextLine))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return lineNumberReader

func getComponent_1(index):
    return self.componentInterfaceVector.get_1(index)

func toString_0():
    var stringBuilder = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.componentInterfaceVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var componentInterface = self.componentInterfaceVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuilder.append_1(J.d_toString_0(componentInterface))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuilder.append_1(CommonSeps.getInstance_0().NEW_LINE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuilder)

func compareTo_1(hardwareInterface):
    return true

func difference_1(hardwareInterface):
    return StdUtil.getInstance_0().NULL_TABLE

