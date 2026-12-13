# Generated Code Do Not Modify
# package org.allbinary.android
class_name AndroidServicesUtil
extends JObject

const jinterfaces_AndroidServicesUtil = " "
const jclassname_AndroidServicesUtil = "org.allbinary.android.AndroidServicesUtil"
var logUtil = null
var resourceUtil = null
var SERVICE_LIMIT_MAX = 1000
var IS_SERVICE_RUNNING = "isServiceRunning"
var SERVICE_NOT_FOUND_RUNNING = "Service not found Running: "
static var instance = null
static func jget_instance():
    jclinit_AndroidServicesUtil()
    return instance
static func jset_instance(value):
    jclinit_AndroidServicesUtil()
    instance = value
    return value

static var jclinitstate_AndroidServicesUtil = false
static func jclinit_AndroidServicesUtil():
    if jclinitstate_AndroidServicesUtil:
        return
    jclinitstate_AndroidServicesUtil = true
    instance = AndroidServicesUtil.new().jinit_AndroidServicesUtil_0()

func jfields_AndroidServicesUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.resourceUtil = ResourceUtil.getInstance_0()
    return self

func jinit_AndroidServicesUtil_0():
    jclinit_AndroidServicesUtil()
    super.jinit_JObject_0()
    self.jfields_AndroidServicesUtil()
    return self

static func getInstance_0():
    jclinit_AndroidServicesUtil()
    return AndroidServicesUtil.instance

func isServiceRunning_1(name):
    var activityManager = self.resourceUtil.getContext_0().getSystemService_1(Context.ACTIVITY_SERVICE)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var runningServicesList = activityManager.getRunningServices_1(self.SERVICE_LIMIT_MAX)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var runningServiceInfo = null
    var serviceComponent = null
    var serviceName = null
    var size = runningServicesList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < size):
            runningServiceInfo = runningServicesList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            serviceComponent = runningServiceInfo.service
            serviceName = J.d_toString_0(serviceComponent)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (J.s_indexOf_1(serviceName, name) >= 0):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    self.logUtil.putF_3((J.jstrs(self.SERVICE_NOT_FOUND_RUNNING) + J.jstrs(name)), self, self.IS_SERVICE_RUNNING)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

