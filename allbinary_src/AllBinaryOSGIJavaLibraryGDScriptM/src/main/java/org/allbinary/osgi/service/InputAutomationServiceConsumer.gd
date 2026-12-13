# Generated Code Do Not Modify
# package org.allbinary.osgi.service
class_name InputAutomationServiceConsumer
extends JObject

const jinterfaces_InputAutomationServiceConsumer = " "
const jclassname_InputAutomationServiceConsumer = "org.allbinary.osgi.service.InputAutomationServiceConsumer"
var logUtil = null
var commonStrings = null
var osgiServiceUtil = null
var registryName = null
var bundleContext = null
var osgiServiceVisitorInterface = null

func jfields_InputAutomationServiceConsumer():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.osgiServiceUtil = OSGIServiceUtil.getInstance_0()
    return self

func jinit_InputAutomationServiceConsumer_3(registryName, bundleContext, osgiServiceVisitorInterface):
    super.jinit_JObject_0()
    self.jfields_InputAutomationServiceConsumer()
    setRegistryName_1(registryName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setBundleContext_1(bundleContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setOsgiServiceVisitorInterface_1(osgiServiceVisitorInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func process_0():
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var vector = self.osgiServiceUtil.getServicesObjectVector_2(getBundleContext_0(), getServiceReferences_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs((J.jstrs("Processing ") + J.jstr(vector.size_0()))) + J.jstrs(" Services")), self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var osgiServiceInterface = null
    if true:
        var index = 0
        while (index < size):
            osgiServiceInterface = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (not getOsgiServiceVisitorInterface_0().visit_1(osgiServiceInterface)):
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Unable to process service: ") + J.jstr(osgiServiceInterface))))
                return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getServiceReferences_0():
    return getBundleContext_0().getServiceReferences_2(getRegistryName_0(), null)

func getBundleContext_0():
    return self.bundleContext

func setBundleContext_1(aBundleContext):
    self.bundleContext = aBundleContext

func getRegistryName_0():
    return self.registryName

func setRegistryName_1(registryName):
    self.registryName = registryName

func getOsgiServiceVisitorInterface_0():
    return self.osgiServiceVisitorInterface

func setOsgiServiceVisitorInterface_1(osgiServiceVisitorInterface):
    self.osgiServiceVisitorInterface = osgiServiceVisitorInterface

