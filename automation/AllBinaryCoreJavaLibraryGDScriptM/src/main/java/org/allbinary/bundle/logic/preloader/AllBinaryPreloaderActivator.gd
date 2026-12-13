# Generated Code Do Not Modify
# package org.allbinary.bundle.logic.preloader
class_name AllBinaryPreloaderActivator
extends JObject

const jinterfaces_AllBinaryPreloaderActivator = " BundleActivator "
const jclassname_AllBinaryPreloaderActivator = "org.allbinary.bundle.logic.preloader.AllBinaryPreloaderActivator"
var logUtil = null
var commonStrings = null
static var context = null
static func jget_context():
    return context
static func jset_context(value):
    context = value
    return value
static var CRYPT_REGISTRY_NAME = "bundle.abcs.logic.system.loader.CryptService"
static func jget_CRYPT_REGISTRY_NAME():
    return CRYPT_REGISTRY_NAME
static func jset_CRYPT_REGISTRY_NAME(value):
    CRYPT_REGISTRY_NAME = value
    return value

func jfields_AllBinaryPreloaderActivator():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_AllBinaryPreloaderActivator_0():
    super.jinit_JObject_0()
    self.jfields_AllBinaryPreloaderActivator()
    pass
    return self

static func getBundleContext_0():
    return AllBinaryPreloaderActivator.context

func start_1(context):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "start")
        if JThrowable.any_pending and JThrowable.pending != null: break
        AllBinaryPreloaderActivator.context = context
        registerAsService_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "start", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func registerAsService_0():
    var properties = StdUtil.getInstance_0().createHashtable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var serviceRegistration = AllBinaryPreloaderActivator.context.registerService_3(AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME, CryptServiceFactory.new().jinit_CryptServiceFactory_0(), properties)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var serviceReference = serviceRegistration.getReference_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    serviceReference = AllBinaryPreloaderActivator.context.getServiceReference_1(AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (serviceReference == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("No Such Service Reference"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func stop_1(context):
    self.logUtil.putF_3(self.commonStrings.START, self, "stop")
    if JThrowable.any_pending and JThrowable.pending != null: return

