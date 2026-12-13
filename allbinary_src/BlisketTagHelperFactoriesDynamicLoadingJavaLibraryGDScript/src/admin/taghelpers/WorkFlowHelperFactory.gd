# Generated Code Do Not Modify
# package admin.taghelpers
class_name WorkFlowHelperFactory
extends JObject

const jinterfaces_WorkFlowHelperFactory = " TagHelperFactoryInterface "
const jclassname_WorkFlowHelperFactory = "admin.taghelpers.WorkFlowHelperFactory"
static var CLASSNAME = "admin.taghelpers.WorkFlowHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "WorkFlowHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_WorkFlowHelperFactory():
    return self

func jinit_WorkFlowHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_WorkFlowHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(WorkFlowHelperFactory.FACTORYNAME, WorkFlowHelperFactory.CLASSNAME, hashMap, pageContext)

