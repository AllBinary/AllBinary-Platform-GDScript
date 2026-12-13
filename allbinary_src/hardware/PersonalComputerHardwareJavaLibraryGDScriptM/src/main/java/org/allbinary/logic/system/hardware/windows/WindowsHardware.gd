# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.windows
class_name WindowsHardware
extends JObject

const jinterfaces_WindowsHardware = " HardwareInterface "
const jclassname_WindowsHardware = "org.allbinary.logic.system.hardware.windows.WindowsHardware"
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
var NAME = "Windows Hardware Profile"
var MINHARDWARE = 0
var componentFactory = null

func jfields_WindowsHardware():
    self.componentFactory = ComponentFactory.getInstance_0()
    return self

func jinit_WindowsHardware_0():
    super.jinit_JObject_0()
    self.jfields_WindowsHardware()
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
        if (self.componentInterfaceVector.size_0() < self.MINHARDWARE):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Not Enough Data For A Valid License On Windows"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getComponentType_1(component):
    if (J.s_indexOf_1(component, J.d_toString_0(self.componentFactory.ETHERNET)) >= 0):
        return J.d_toString_0(self.componentFactory.ETHERNET)
    elif (J.s_indexOf_1(component, J.d_toString_0(self.componentFactory.BRIDGE)) >= 0):
        return J.d_toString_0(self.componentFactory.BRIDGE)
    elif (J.s_indexOf_1(component, J.d_toString_0(self.componentFactory.IDE)) >= 0):
        return J.d_toString_0(self.componentFactory.IDE)
    elif (J.s_indexOf_1(component, J.d_toString_0(self.componentFactory.MULTIMEDIA)) >= 0):
        return J.d_toString_0(self.componentFactory.MULTIMEDIA)
    elif (J.s_indexOf_1(component, J.d_toString_0(self.componentFactory.SCSI)) >= 0):
        return J.d_toString_0(self.componentFactory.SCSI)
    elif (J.s_indexOf_1(component, J.d_toString_0(self.componentFactory.USB)) >= 0):
        return J.d_toString_0(self.componentFactory.USB)
    elif (J.s_indexOf_1(component, J.d_toString_0(self.componentFactory.VGA)) >= 0):
        return J.d_toString_0(self.componentFactory.VGA)
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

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

