# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefronts
class_name BasicStoreFront
extends JObject

const jinterfaces_BasicStoreFront = " BasicStoreFrontInterface "
const jclassname_BasicStoreFront = "org.allbinary.business.context.modules.storefronts.BasicStoreFront"
var name = null
var userName = null
var basketName = null
var homeHostName = null
var homeHostNamePath = null
var hostName = null
var hostNamePath = null
var testHomeHostName = null
var testHomeHostNamePath = null
var testHostName = null
var testHostNamePath = null
var imagePath = null
var staticPath = null
var categoryPath = null
var inventoryControl = null
var subStores = null
var tagLocation = null
var packageLocation = null
var ftp = null
var ftpPath = null
var ftpUserName = null
var ftpPassword = null
var testFtp = null
var testFtpPath = null
var testFtpUserName = null
var testFtpPassword = null
var timeCreated = null
var lastModified = null

func jfields_BasicStoreFront():
    return self

func jinit_BasicStoreFront_0():
    super.jinit_JObject_0()
    self.jfields_BasicStoreFront()
    pass
    return self

func jinit_BasicStoreFront_1(storeHashMap):
    super.jinit_JObject_0()
    self.jfields_BasicStoreFront()
    var storeFrontData = StoreFrontData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = storeHashMap.get_1(storeFrontData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userName = storeHashMap.get_1(UserData.USERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basketName = storeHashMap.get_1(storeFrontData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.homeHostName = storeHashMap.get_1(storeFrontData.HOMEHOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.homeHostNamePath = storeHashMap.get_1(storeFrontData.HOMEHOSTNAMEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.hostName = storeHashMap.get_1(storeFrontData.HOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.hostNamePath = storeHashMap.get_1(storeFrontData.HOSTNAMEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.testHomeHostName = storeHashMap.get_1(storeFrontData.TESTHOMEHOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.testHomeHostNamePath = storeHashMap.get_1(storeFrontData.TESTHOMEHOSTNAMEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.testHostName = storeHashMap.get_1(storeFrontData.TESTHOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.testHostNamePath = storeHashMap.get_1(storeFrontData.TESTHOSTNAMEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imagePath = storeHashMap.get_1(storeFrontData.IMAGEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.staticPath = storeHashMap.get_1(storeFrontData.STATICPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.categoryPath = storeHashMap.get_1(storeFrontData.CATEGORYPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.inventoryControl = storeHashMap.get_1(storeFrontData.INVENTORYCONTROL)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.subStores = storeHashMap.get_1(storeFrontData.SUBSTORES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tagLocation = storeHashMap.get_1(storeFrontData.TAGLOCATION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.packageLocation = storeHashMap.get_1(storeFrontData.PACKAGELOCATION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.ftp = storeHashMap.get_1(storeFrontData.FTP)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.ftpPath = storeHashMap.get_1(storeFrontData.FTPPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.ftpUserName = storeHashMap.get_1(storeFrontData.FTPUSERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.ftpPassword = storeHashMap.get_1(storeFrontData.FTPPASSWORD)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.testFtp = storeHashMap.get_1(storeFrontData.TESTFTP)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.testFtpPath = storeHashMap.get_1(storeFrontData.TESTFTPPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.testFtpUserName = storeHashMap.get_1(storeFrontData.TESTFTPUSERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.testFtpPassword = storeHashMap.get_1(storeFrontData.TESTFTPPASSWORD)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.timeCreated = storeHashMap.get_1(EntryData.getInstance_0().TIMECREATED)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.lastModified = storeHashMap.get_1(EntryData.getInstance_0().LASTMODIFIED)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTestHtmlPath_0():
    return (URLGLOBALS.getTestHtmlPath_0() + getCurrentHostNamePath_0())

func getCurrentHostName_0():
    var location = null
    if URLGLOBALS.isTestingMode_0():
        location = getTestHostName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        location = getHostName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return location

func getCurrentHostNamePath_0():
    var location = null
    if URLGLOBALS.isTestingMode_0():
        location = getTestHostNamePath_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        location = getHostNamePath_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return location

func getCurrentHomeHostName_0():
    var location = null
    if URLGLOBALS.isTestingMode_0():
        location = getTestHomeHostName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        location = getHomeHostName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return location

func getCurrentHomeHostNamePath_0():
    var location = null
    if URLGLOBALS.isTestingMode_0():
        location = getTestHomeHostNamePath_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        location = getHomeHostNamePath_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return location

func getName_0():
    return self.name

func getUserName_0():
    return self.userName

func getBasketName_0():
    return self.basketName

func getHomeHostName_0():
    return self.homeHostName

func getHomeHostNamePath_0():
    return self.homeHostNamePath

func getHostName_0():
    return self.hostName

func getHostNamePath_0():
    return self.hostNamePath

func getTestHomeHostName_0():
    return self.testHomeHostName

func getTestHomeHostNamePath_0():
    return self.testHomeHostNamePath

func getTestHostName_0():
    return self.testHostName

func getTestHostNamePath_0():
    return self.testHostNamePath

func getStaticPath_0():
    return self.staticPath

func getCategoryPath_0():
    return self.categoryPath

func getInventoryControl_0():
    return self.inventoryControl

func getSubStores_0():
    while true:
        var tokenizer = Tokenizer.new().jinit_Tokenizer_1(CommonSeps.getInstance_0().SEMICOLON)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var subStoreVector = tokenizer.getTokensFromString_2(self.subStores, BasicArrayListD.new().jinit_BasicArrayListD_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return subStoreVector
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getTagLocation_0():
    return self.tagLocation

func getPackageLocation_0():
    return self.packageLocation

func getFtp_0():
    return self.ftp

func getFtpUserName_0():
    return self.ftpUserName

func getFtpPassword_0():
    return self.ftpPassword

func getTestFtp_0():
    return self.testFtp

func getTestFtpUserName_0():
    return self.testFtpUserName

func getTestFtpPassword_0():
    return self.testFtpPassword

func getFtpPath_0():
    return self.ftpPath

func getTestFtpPath_0():
    return self.testFtpPath

func getTimeCreated_0():
    return self.timeCreated

func getLastModified_0():
    return self.lastModified

