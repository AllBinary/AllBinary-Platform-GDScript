# Generated Code Do Not Modify
# package org.allbinary.osgi.service
class_name OSGIServiceUtil
extends JObject

const jinterfaces_OSGIServiceUtil = " "
const jclassname_OSGIServiceUtil = "org.allbinary.osgi.service.OSGIServiceUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_OSGIServiceUtil()
    return instance
static func jset_instance(value):
    jclinit_OSGIServiceUtil()
    instance = value
    return value

static var jclinitstate_OSGIServiceUtil = false
static func jclinit_OSGIServiceUtil():
    if jclinitstate_OSGIServiceUtil:
        return
    jclinitstate_OSGIServiceUtil = true
    instance = OSGIServiceUtil.new().jinit_OSGIServiceUtil_0()

func jfields_OSGIServiceUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_OSGIServiceUtil()
    return OSGIServiceUtil.instance

func jinit_OSGIServiceUtil_0():
    jclinit_OSGIServiceUtil()
    super.jinit_JObject_0()
    self.jfields_OSGIServiceUtil()
    pass
    return self

func getServicesObjectVector_2(bundleContext, serviceReferences):
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (serviceReferences != null):
        var size = J.jlen(serviceReferences)
        self.logUtil.putF_3((J.jstrs("Service References: ") + J.jstr(size)), self, "getServicesObjectVector")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < size):
                var serviceReference = serviceReferences[index]
                if (serviceReference != null):
                    var osgiServiceInterface = bundleContext.getService_1(serviceReference)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if (osgiServiceInterface == null):
                        JThrowable.jraise(Exception.new().jinit_Exception_1("No Service For Reference"))
                        return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    vector.add_1(osgiServiceInterface)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

