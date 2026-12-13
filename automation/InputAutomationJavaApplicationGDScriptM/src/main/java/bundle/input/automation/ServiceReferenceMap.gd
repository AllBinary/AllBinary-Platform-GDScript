# Generated Code Do Not Modify
# package bundle.input.automation
class_name ServiceReferenceMap
extends JObject

const jinterfaces_ServiceReferenceMap = " Map "
const jclassname_ServiceReferenceMap = "bundle.input.automation.ServiceReferenceMap"
var serviceReference = null

func jfields_ServiceReferenceMap():
    return self

func jinit_ServiceReferenceMap_1(serviceReference):
    super.jinit_JObject_0()
    self.jfields_ServiceReferenceMap()
    self.serviceReference = serviceReference
    return self

func size_0():
    return (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func isEmpty_0():
    return false

func containsKey_1(key):
    return false

func containsValue_1(value):
    return false

func get_1(key):
    return self.serviceReference.getProperty_1(key)

func put_2(key, value):
    return J.jnil()

func remove_1(key):
    return J.jnil()

func putAll_1(m):
    pass

func clear_0():
    pass

func keySet_0():
    var keyStringArray = self.serviceReference.getPropertyKeys_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func values_0():
    return J.jnil()

func entrySet_0():
    return J.jnil()

static func toString_1(map):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

