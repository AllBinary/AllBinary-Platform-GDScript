# Generated Code Do Not Modify
# package taghelpers.transform.info
class_name TransformInfoHelperFactory
extends JObject

const jinterfaces_TransformInfoHelperFactory = " TagHelperFactoryInterface "
const jclassname_TransformInfoHelperFactory = "taghelpers.transform.info.TransformInfoHelperFactory"
static var CLASSNAME = "taghelpers.transform.info.TransformInfoHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "TransformInfoHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_TransformInfoHelperFactory():
    return self

func jinit_TransformInfoHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_TransformInfoHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(TransformInfoHelperFactory.FACTORYNAME, TransformInfoHelperFactory.CLASSNAME, hashMap, pageContext)

