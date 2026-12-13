# Generated Code Do Not Modify
# package org.allbinary.osgi
class_name OSGIActivatorUtil
extends JObject

const jinterfaces_OSGIActivatorUtil = " "
const jclassname_OSGIActivatorUtil = "org.allbinary.osgi.OSGIActivatorUtil"

func jfields_OSGIActivatorUtil():
    return self

func jinit_OSGIActivatorUtil_0():
    super.jinit_JObject_0()
    self.jfields_OSGIActivatorUtil()
    pass
    return self

static func registerAsService_3(bundleContext, anyType, serviceName):
    OSGIActivatorUtil.registerAsService_4(bundleContext, anyType, serviceName, StdUtil.getInstance_0().createHashtable_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

static func registerAsService_4(bundleContext, anyType, serviceName, properties):
    var serviceRegistration = bundleContext.registerService_3(serviceName, anyType, properties)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var serviceReference = serviceRegistration.getReference_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    serviceReference = bundleContext.getServiceReference_1(serviceName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(serviceReference, NullServiceReferenceFactory.getInstance_0().NULL_SERVICE_REFERENCE):
        JThrowable.jraise(Exception.new().jinit_Exception_1("No Such Service Reference"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

