# Generated Code Do Not Modify
# package admin.taghelpers
class_name DownloadItemsHelperFactory
extends JObject

const jinterfaces_DownloadItemsHelperFactory = " TagHelperFactoryInterface "
const jclassname_DownloadItemsHelperFactory = "admin.taghelpers.DownloadItemsHelperFactory"
static var CLASSNAME = "admin.taghelpers.DownloadItemsHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "DownloadItemsHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_DownloadItemsHelperFactory():
    return self

func jinit_DownloadItemsHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_DownloadItemsHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(DownloadItemsHelperFactory.FACTORYNAME, DownloadItemsHelperFactory.CLASSNAME, hashMap, pageContext)

