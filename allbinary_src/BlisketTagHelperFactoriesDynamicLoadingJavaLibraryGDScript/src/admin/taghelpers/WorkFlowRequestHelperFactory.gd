# Generated Code Do Not Modify
# package admin.taghelpers
class_name WorkFlowRequestHelperFactory
extends JObject

const jinterfaces_WorkFlowRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_WorkFlowRequestHelperFactory = "admin.taghelpers.WorkFlowRequestHelperFactory"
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

func jfields_WorkFlowRequestHelperFactory():
    return self

func jinit_WorkFlowRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_WorkFlowRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(WorkFlowRequestHelperFactory.FACTORYNAME, WorkFlowRequestHelperFactory.CLASSNAME, hashMap, pageContext)

