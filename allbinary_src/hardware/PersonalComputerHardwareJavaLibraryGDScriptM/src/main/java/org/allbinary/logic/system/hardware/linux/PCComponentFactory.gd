# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.linux
class_name PCComponentFactory
extends JObject

const jinterfaces_PCComponentFactory = " "
const jclassname_PCComponentFactory = "org.allbinary.logic.system.hardware.linux.PCComponentFactory"
var logUtil = null
var componentFactory = null
static var instance = null
static func jget_instance():
    jclinit_PCComponentFactory()
    return instance
static func jset_instance(value):
    jclinit_PCComponentFactory()
    instance = value
    return value

static var jclinitstate_PCComponentFactory = false
static func jclinit_PCComponentFactory():
    if jclinitstate_PCComponentFactory:
        return
    jclinitstate_PCComponentFactory = true
    instance = PCComponentFactory.new().jinit_PCComponentFactory_0()

func jfields_PCComponentFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.componentFactory = ComponentFactory.getInstance_0()
    return self

static func getInstance_0():
    jclinit_PCComponentFactory()
    return PCComponentFactory.instance

func jinit_PCComponentFactory_0():
    jclinit_PCComponentFactory()
    super.jinit_JObject_0()
    self.jfields_PCComponentFactory()
    pass
    return self

func getInstance_2(component, componentData):
    while true:
        if (component != null):
            if (J.s_compareTo_1(component, J.d_toString_0(self.componentFactory.ETHERNET)) == 0):
                var jreturnN69015 = Ethernet.new().jinit_Ethernet_1(componentData)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN69015
            elif (J.s_compareTo_1(component, J.d_toString_0(self.componentFactory.BRIDGE)) == 0):
                var jreturnN68968 = Bridge.new().jinit_Bridge_1(componentData)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68968
            elif (J.s_compareTo_1(component, J.d_toString_0(self.componentFactory.IDE)) == 0):
                var jreturnN68921 = HardDriveController.new().jinit_HardDriveController_1(componentData)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68921
            elif (J.s_compareTo_1(component, J.d_toString_0(self.componentFactory.MULTIMEDIA)) == 0):
                var jreturnN68874 = Media.new().jinit_Media_1(componentData)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68874
            elif (J.s_compareTo_1(component, J.d_toString_0(self.componentFactory.SCSI)) == 0):
                var jreturnN68827 = HardDriveController.new().jinit_HardDriveController_1(componentData)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68827
            elif (J.s_compareTo_1(component, J.d_toString_0(self.componentFactory.USB)) == 0):
                var jreturnN68780 = Usb.new().jinit_Usb_1(componentData)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68780
            elif (J.s_compareTo_1(component, J.d_toString_0(self.componentFactory.VGA)) == 0):
                var jreturnN68733 = Video.new().jinit_Video_1(componentData)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68733
            elif (J.s_compareTo_1(component, J.d_toString_0(self.componentFactory.PCI)) == 0):
                var jreturnN68686 = PCI.new().jinit_PCI_1(componentData)
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68686
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69060 = Unknown.new().jinit_Unknown_1(componentData)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69060
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().FACTORYERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return Unknown.new().jinit_Unknown_1(commonStrings.EXCEPTION)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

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
    elif (J.s_compareTo_1(component, J.d_toString_0(self.componentFactory.PCI)) == 0):
        return J.d_toString_0(self.componentFactory.PCI)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(self.componentFactory.UNKNOWN)

