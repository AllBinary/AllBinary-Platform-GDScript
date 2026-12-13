# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
class_name StoreFrontData
extends JObject

const jinterfaces_StoreFrontData = " "
const jclassname_StoreFrontData = "org.allbinary.business.context.modules.storefront.StoreFrontData"
var CANCEL = "Cancel Store Front"
var SELECT = "Select Store Front"
var INSTALL = "Install Store Front"
var INSTALL_COMPLETE = "Install Store Front Complete"
var NAME = "STOREFRONT_NAME"
var CURRENTHOSTNAME = "STOREFRONT_CURRENTHOSTNAME"
var CURRENTHOSTNAMEPATH = "STOREFRONT_CURRENTHOSTNAMEPATH"
var CURRENTHOMEHOSTNAME = "STOREFRONT_CURRENTHOMEHOSTNAME"
var CURRENTHOMEHOSTNAMEPATH = "STOREFRONT_CURRENTHOMEHOSTNAMEPATH"
var HOMEHOSTNAME = "STOREFRONT_HOMEHOSTNAME"
var HOMEHOSTNAMEPATH = "STOREFRONT_HOMEHOSTNAMEPATH"
var HOSTNAME = "STOREFRONT_HOSTNAME"
var HOSTNAMEPATH = "STOREFRONT_HOSTNAMEPATH"
var TESTHOMEHOSTNAME = "STOREFRONT_TESTHOMEHOSTNAME"
var TESTHOMEHOSTNAMEPATH = "STOREFRONT_TESTHOMEHOSTNAMEPATH"
var TESTHOSTNAME = "STOREFRONT_TESTHOSTNAME"
var TESTHOSTNAMEPATH = "STOREFRONT_TESTHOSTNAMEPATH"
var IMAGEPATH = "STOREFRONT_IMAGEPATH"
var STATICPATH = "STOREFRONT_STATICPATH"
var CATEGORYPATH = "STOREFRONT_CATEGORYPATH"
var INVENTORYCONTROL = "STOREFRONT_INVENTORYCONTROL"
var CONFIGURATION = "STOREFRONT_CONFIGURATION"
var SUBSTORES = "STOREFRONT_SUBSTORES"
var TAGLOCATION = "STOREFRONT_TAGLOCATION"
var PACKAGELOCATION = "STOREFRONT_PACKAGELOCATION"
var FTP = "STOREFRONT_FTP"
var FTPPATH = "STOREFRONT_FTPPATH"
var FTPUSERNAME = "STOREFRONT_FTPUSERNAME"
var FTPPASSWORD = "STOREFRONT_FTPPASSWORD"
var TESTFTP = "STOREFRONT_TESTFTP"
var TESTFTPPATH = "STOREFRONT_TESTFTPPATH"
var TESTFTPUSERNAME = "STOREFRONT_TESTFTPUSERNAME"
var TESTFTPPASSWORD = "STOREFRONT_TESTFTPPASSWORD"
var SELECTSTORENAME = "STOREFRONT_SELECTSTORENAME"
static var instance = null
static func jget_instance():
    jclinit_StoreFrontData()
    return instance
static func jset_instance(value):
    jclinit_StoreFrontData()
    instance = value
    return value

static var jclinitstate_StoreFrontData = false
static func jclinit_StoreFrontData():
    if jclinitstate_StoreFrontData:
        return
    jclinitstate_StoreFrontData = true
    instance = StoreFrontData.new().jinit_StoreFrontData_0()

func jfields_StoreFrontData():
    return self

func jinit_StoreFrontData_0():
    jclinit_StoreFrontData()
    super.jinit_JObject_0()
    self.jfields_StoreFrontData()
    return self

static func getInstance_0():
    jclinit_StoreFrontData()
    return StoreFrontData.instance

