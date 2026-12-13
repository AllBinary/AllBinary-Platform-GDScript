# Generated Code Do Not Modify
# package admin.taghelpers
class_name CustomLoaderHelperFactory
extends JObject

const jinterfaces_CustomLoaderHelperFactory = " TagHelperFactoryInterface "
const jclassname_CustomLoaderHelperFactory = "admin.taghelpers.CustomLoaderHelperFactory"
static var CLASSNAME = "admin.taghelpers.CustomLoaderHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "CustomLoaderHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_CustomLoaderHelperFactory():
    return self

func jinit_CustomLoaderHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_CustomLoaderHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    var abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return HelperFactory.getInstance_5(abeClientInformation, CustomLoaderHelperFactory.FACTORYNAME, CustomLoaderHelperFactory.CLASSNAME, hashMap, pageContext)

func getInstance_1(abeClientInformation):
    return HelperFactory.getInstance_3(abeClientInformation, CustomLoaderHelperFactory.FACTORYNAME, CustomLoaderHelperFactory.CLASSNAME)

