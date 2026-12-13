# Generated Code Do Not Modify
# package admin.taghelpers
class_name DownloadItemsRequestHelperFactory
extends JObject

const jinterfaces_DownloadItemsRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_DownloadItemsRequestHelperFactory = "admin.taghelpers.DownloadItemsRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.DownloadItemsRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "DownloadItemsRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_DownloadItemsRequestHelperFactory():
    return self

func jinit_DownloadItemsRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_DownloadItemsRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(DownloadItemsRequestHelperFactory.FACTORYNAME, DownloadItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

