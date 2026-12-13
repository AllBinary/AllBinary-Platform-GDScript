# Generated Code Do Not Modify
# package org.allbinary.data.resource
class_name ResourceUtil
extends JObject

const jinterfaces_ResourceUtil = " "
const jclassname_ResourceUtil = "org.allbinary.data.resource.ResourceUtil"
var logUtil = null
var context = null
var resources = null
var hashMap = null
static var instance = null
static func jget_instance():
    jclinit_ResourceUtil()
    return instance
static func jset_instance(value):
    jclinit_ResourceUtil()
    instance = value
    return value

static var jclinitstate_ResourceUtil = false
static func jclinit_ResourceUtil():
    if jclinitstate_ResourceUtil:
        return
    jclinitstate_ResourceUtil = true
    instance = ResourceUtil.new().jinit_ResourceUtil_0()

func jfields_ResourceUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.context = NullUtil.getInstance_0().NULL_OBJECT
    self.resources = NullUtil.getInstance_0().NULL_OBJECT
    self.hashMap = StdUtil.getInstance_0().createHashtable_0()
    return self

static func getInstance_0():
    jclinit_ResourceUtil()
    return ResourceUtil.instance

func jinit_ResourceUtil_0():
    jclinit_ResourceUtil()
    super.jinit_JObject_0()
    self.jfields_ResourceUtil()
    pass
    return self

func setLoadingPaths_2(path, ext):
    self.logUtil.putF_3(CommonStrings.getInstance_0().NOT_IMPLEMENTED, self, "setLoadingPaths")
    if JThrowable.any_pending and JThrowable.pending != null: return

func getContext_0():
    return self.context

func setContextFromActivity_1(activity):
    self.context = activity

func setContext_1(aContext):
    self.context = aContext

func getResourceId_1(resource):
    var value = self.hashMap.get_1(resource)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if not J.jsame(DebugFactory.getInstance_0(), NoDebug.getInstance_0()):
        PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(resource).append_1(CommonSeps.getInstance_0().COLON).append_1(J.d_toString_0(value))), self, "getResourceId")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return value

func addResource_2(resource, value):
    if not J.jsame(DebugFactory.getInstance_0(), NoDebug.getInstance_0()):
        PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(resource).append_1(CommonSeps.getInstance_0().COLON).append_1(J.d_toString_0(value))), self, "addResource")
        if JThrowable.any_pending and JThrowable.pending != null: return
        if containsDuplicate_2(resource, value):
            ForcedLogUtil.log_2(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Found Duplicate Resource: ").append_1(resource)), self)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.hashMap.put_2(resource, value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func containsDuplicate_2(resource, value):
    var objectArray = HashtableUtil.getInstance_0().getKeysAsArray_1(self.hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = J.jlen(objectArray)
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp19 = index
            if not ((jtemp19 >= 0)): break
            var integer = self.hashMap.get_1(objectArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if not J.jsame(resource, objectArray[index]):
                if not J.jsame(value, integer):
                    if J.jsame(J.d_intValue_0(value), J.d_intValue_0(integer)):
                        return true
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func setResources_1(resources):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Resource Loader: ").append_1(J.d_getClass_0(resources).getName_0())), self, "setResources")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.resources = resources

func getResourceAsStream_1(resource):
    var integer = self.hashMap.get_1(resource)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var id = J.d_intValue_0(integer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var resources = (self.resources)
    var inputStream = resources.openRawResource_1(id)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (inputStream != null):
        return inputStream
    return inputStream

