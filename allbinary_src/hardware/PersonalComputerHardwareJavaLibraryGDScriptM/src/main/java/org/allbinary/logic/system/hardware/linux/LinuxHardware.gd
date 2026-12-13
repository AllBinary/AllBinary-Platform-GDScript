# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.linux
class_name LinuxHardware
extends JObject

const jinterfaces_LinuxHardware = " HardwareInterface "
const jclassname_LinuxHardware = "org.allbinary.logic.system.hardware.linux.LinuxHardware"
var logUtil = null
var commonStrings = null
var componentInterfaceVector = null
var videoInterfaceVector = null
var hardDriveControllerInterfaceVector = null
var cpuInterfaceVector = null
var usbInterfaceVector = null
var ethernetInterfaceVector = null
var multimediaInterfaceVector = null
var fireWireInterfaceVector = null
var bridgeInterfaceVector = null
var hardDriveInterfaceVector = null
var macInterfaceVector = null
var monitorInterfaceVector = null
var NAME = "Linux Hardware Profile"
var MINHARDWARE = 5
static var PCIFILE = "/proc/pci"
static func jget_PCIFILE():
    return PCIFILE
static func jset_PCIFILE(value):
    PCIFILE = value
    return value

func jfields_LinuxHardware():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_LinuxHardware_1(path):
    super.jinit_JObject_0()
    self.jfields_LinuxHardware()
    init_1(path)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_LinuxHardware_0():
    super.jinit_JObject_0()
    self.jfields_LinuxHardware()
    init_1(LinuxHardware.PCIFILE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (self.componentInterfaceVector.size_0() < self.MINHARDWARE):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Not Enough Data For A Valid License On Linux"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var cpu = Cpu.new().jinit_Cpu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (cpu != null):
        self.cpuInterfaceVector.add_1(cpu)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.componentInterfaceVector.add_1(cpu)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OS_):
        self.logUtil.putF_3((J.jstrs("Hardware Data: ") + J.jstrs(toString_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(filePath):
    var lineNumberReader = null
    while true:
        init_2(lineNumberReader, filePath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OS_):
            self.logUtil.put_4((J.jstrs("Hardware Data: ") + J.jstrs(toString_0())), self, self.commonStrings.CONSTRUCTOR, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_2(lineNumberReader, filePath):
    while true:
        self.componentInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.videoInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.hardDriveControllerInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.cpuInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.usbInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.ethernetInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.multimediaInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.fireWireInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.bridgeInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.hardDriveInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.macInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.monitorInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var pciFile = FileReader.new().jinit_FileReader_1(filePath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        lineNumberReader = LineNumberReader.new().jinit_LineNumberReader_1(pciFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (lineNumberReader == null):
            var fileVector = SubDirectory.getInstance_0().search_2(filePath, AbFile.createAbFile_1(FilePathData.getInstance_0().PATH_START))
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not fileVector.isEmpty_0()):
                var file = fileVector.get_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
                lineNumberReader = LineNumberReader.new().jinit_LineNumberReader_1(FileReader.new().jinit_FileReader_1(file.getPath_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (lineNumberReader == null):
                JThrowable.jraise(Exception.new().jinit_Exception_1("No Linux File Data"))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (lineNumberReader != null):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OS_):
                self.logUtil.putF_3("PCI File Found", self, self.commonStrings.CONSTRUCTOR)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var nextLine = lineNumberReader.readLine_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            while (nextLine != null):
                if isNextHardware_1(nextLine):
                    break
                if JThrowable.any_pending and JThrowable.pending != null: break
                nextLine = lineNumberReader.readLine_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            while isNextHardware_1(nextLine):
                var componentData = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OS_):
                    self.logUtil.putF_3((J.jstrs("Found Hardware Device: ") + J.jstr(self.componentInterfaceVector.size_0())), self, self.commonStrings.CONSTRUCTOR)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                componentData.append_1(nextLine)
                if JThrowable.any_pending and JThrowable.pending != null: break
                componentData.append_1(CommonSeps.getInstance_0().NEW_LINE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                nextLine = lineNumberReader.readLine_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var componentType = PCComponentFactory.getInstance_0().getComponentType_1(nextLine)
                if JThrowable.any_pending and JThrowable.pending != null: break
                while true:
                    componentData.append_1(nextLine)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    componentData.append_1(CommonSeps.getInstance_0().NEW_LINE)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    nextLine = lineNumberReader.readLine_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if ((nextLine == null) or isNextHardware_1(nextLine)):
                        break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var componentInterface = PCComponentFactory.getInstance_0().getInstance_2(componentType, J.d_toString_0(componentData))
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (componentInterface != null):
                    self.componentInterfaceVector.add_1(componentInterface)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OS_):
                self.logUtil.putF_3("Could not load PCI File", self, self.commonStrings.CONSTRUCTOR)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        lineNumberReader.close_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if true:
        if (lineNumberReader != null):
            lineNumberReader.close_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getMultimedia_1(index):
    return self.multimediaInterfaceVector.get_1(index)

func getBridge_1(index):
    return self.bridgeInterfaceVector.get_1(index)

func getCpu_1(index):
    return self.cpuInterfaceVector.get_1(index)

func getEthernet_1(index):
    return self.ethernetInterfaceVector.get_1(index)

func getFireWire_1(index):
    return self.fireWireInterfaceVector.get_1(index)

func getHardDriveController_1(index):
    return self.hardDriveControllerInterfaceVector.get_1(index)

func getHardDrive_1(index):
    return self.hardDriveInterfaceVector.get_1(index)

func getMachineAccessControlAddress_1(index):
    return self.macInterfaceVector.get_1(index)

func getMonitor_1(index):
    return self.monitorInterfaceVector.get_1(index)

func getUsb_1(index):
    return self.usbInterfaceVector.get_1(index)

func getVideo_1(index):
    return self.videoInterfaceVector.get_1(index)

func getComponent_1(index):
    return self.componentInterfaceVector.get_1(index)

func toString_0():
    var hardwareBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.componentInterfaceVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var componentInterface = self.componentInterfaceVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hardwareBuffer.append_1("Component ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hardwareBuffer.appendint_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hardwareBuffer.append_1(": \n")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hardwareBuffer.append_1(J.d_toString_0(componentInterface))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hardwareBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(hardwareBuffer)

func compareTo_1(hardwareInterface):
    return true

func difference_1(hardwareInterface):
    return StdUtil.getInstance_0().NULL_TABLE

func isNextHardware_1(nextLine):
    if (nextLine != null):
        var index = J.s_indexOf_1(nextLine, "Bus")
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if ((index >= 0) and (index < 4)):
            return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

