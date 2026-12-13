# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
class_name StoreFront
extends JObject

const jinterfaces_StoreFront = " StoreFrontInterface "
const jclassname_StoreFront = "org.allbinary.business.context.modules.storefront.StoreFront"
var logUtil = null
var commonStrings = null
var directory = null
var stringUtil = null
var abPathUtil = null
var name = null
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
var contextConfigurationInterface = null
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
var MINCHAR = 0
var MINSTORENAMELENGTH = 1
var MAXCHAR = 255
var EMPTY_STRING = null
var ONE_EMPTY_STRING_ARRAY = null
static var RESOURCES = null
static func jget_RESOURCES():
    jclinit_StoreFront()
    return RESOURCES
static func jset_RESOURCES(value):
    jclinit_StoreFront()
    RESOURCES = value
    return value

static var jclinitstate_StoreFront = false
static func jclinit_StoreFront():
    if jclinitstate_StoreFront:
        return
    jclinitstate_StoreFront = true
    RESOURCES = (J.jstrs(" Resources") + J.jstrs(AbPathData.getInstance_0().SEPARATOR))

func jfields_StoreFront():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.directory = Directory.getInstance_0()
    self.stringUtil = StringUtil.getInstance_0()
    self.abPathUtil = AbPathUtil.getInstance_0()
    self.name = self.stringUtil.EMPTY_STRING
    self.basketName = self.stringUtil.EMPTY_STRING
    self.homeHostName = self.stringUtil.EMPTY_STRING
    self.homeHostNamePath = self.abPathUtil.NO_ABPATH
    self.hostName = self.stringUtil.EMPTY_STRING
    self.hostNamePath = self.abPathUtil.NO_ABPATH
    self.testHomeHostName = self.stringUtil.EMPTY_STRING
    self.testHomeHostNamePath = self.abPathUtil.NO_ABPATH
    self.testHostName = self.stringUtil.EMPTY_STRING
    self.testHostNamePath = self.abPathUtil.NO_ABPATH
    self.imagePath = self.abPathUtil.NO_ABPATH
    self.staticPath = self.abPathUtil.NO_ABPATH
    self.categoryPath = self.abPathUtil.NO_ABPATH
    self.inventoryControl = self.stringUtil.EMPTY_STRING
    self.subStores = self.stringUtil.EMPTY_STRING
    self.tagLocation = self.stringUtil.EMPTY_STRING
    self.packageLocation = self.stringUtil.EMPTY_STRING
    self.ftp = self.stringUtil.EMPTY_STRING
    self.ftpPath = self.abPathUtil.NO_ABPATH
    self.ftpUserName = self.stringUtil.EMPTY_STRING
    self.ftpPassword = self.stringUtil.EMPTY_STRING
    self.testFtp = self.stringUtil.EMPTY_STRING
    self.testFtpPath = self.abPathUtil.NO_ABPATH
    self.testFtpUserName = self.stringUtil.EMPTY_STRING
    self.testFtpPassword = self.stringUtil.EMPTY_STRING
    self.timeCreated = self.stringUtil.EMPTY_STRING
    self.lastModified = self.stringUtil.EMPTY_STRING
    self.EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
    self.ONE_EMPTY_STRING_ARRAY = StringUtil.getInstance_0().ONE_EMPTY_STRING_ARRAY
    return self

func jinit_StoreFront_0():
    jclinit_StoreFront()
    super.jinit_JObject_0()
    self.jfields_StoreFront()
    self.contextConfigurationInterface = ContextConfiguration.new().jinit_ContextConfiguration_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StoreFront_1_HttpServletRequest(request):
    jclinit_StoreFront()
    super.jinit_JObject_0()
    self.jfields_StoreFront()
    getFormData_1(RequestParams.new().jinit_RequestParams_1(request).toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().EMAILLOGGING):
        self.logUtil.putF_3("TWB- needs update for adding and updating context configuration - currently defaults to admin context config", self, "StoreFront")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setContextConfigurationInterface_1(ContextConfigurationInterfaceFactory.getInstance_0().getInstance_1("Admin"))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StoreFront_1_HashMap(hashMap):
    jclinit_StoreFront()
    super.jinit_JObject_0()
    self.jfields_StoreFront()
    getFormData_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var domDocumentString = hashMap.get_1(StoreFrontData.getInstance_0().CONFIGURATION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (domDocumentString == null):
        var document = DomDocumentHelper.create_1(domDocumentString)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        setContextConfigurationInterface_1(ContextConfigurationInterfaceFactory.getInstance_0().getInstance_1(document))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isColumn_1(columnName):
    if ((J.s_compareTo_1(columnName, StoreFrontData.getInstance_0().NAME) == 0) or (J.s_compareTo_1(columnName, UserData.MAINEMAIL) == 0)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func createPath_2(key, hashMap):
    return AbPath.new().jinit_AbPath_2(create_3(self.EMPTY_STRING, key, hashMap), StringUtil.getInstance_0().EMPTY_STRING)

func createPath_3(append, key, hashMap):
    return AbPath.new().jinit_AbPath_2(create_3(append, key, hashMap), StringUtil.getInstance_0().EMPTY_STRING)

func get_2(key, hashMap):
    return create_3(self.EMPTY_STRING, key, hashMap)

func create_3(append, key, hashMap):
    var path = hashMap.get_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if StringValidationUtil.getInstance_0().isEmpty_1(path):
        return self.EMPTY_STRING
    else:
        if isColumn_1(path):
            return (J.jstr(hashMap.get_1(path)) + J.jstrs(append))
        else:
            return path
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getFormData_1(storeHashMap):
    var storeFrontData = StoreFrontData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.name = storeHashMap.get_1(storeFrontData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.basketName = storeHashMap.get_1(storeFrontData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.homeHostName = storeHashMap.get_1(storeFrontData.HOMEHOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.homeHostNamePath = createPath_2(storeFrontData.HOMEHOSTNAMEPATH, storeHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.hostName = storeHashMap.get_1(storeFrontData.HOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.hostNamePath = createPath_2(storeFrontData.HOSTNAMEPATH, storeHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testHomeHostName = storeHashMap.get_1(storeFrontData.TESTHOMEHOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testHomeHostNamePath = createPath_2(storeFrontData.TESTHOMEHOSTNAMEPATH, storeHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testHostName = storeHashMap.get_1(storeFrontData.TESTHOSTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testHostNamePath = createPath_2(storeFrontData.TESTHOSTNAMEPATH, storeHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imagePath = createPath_3(StoreFront.RESOURCES, storeFrontData.IMAGEPATH, storeHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.staticPath = createPath_3((J.jstrs(" Products") + J.jstrs(AbPathData.getInstance_0().SEPARATOR)), storeFrontData.STATICPATH, storeHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.categoryPath = createPath_3(StoreFront.RESOURCES, storeFrontData.CATEGORYPATH, storeHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inventoryControl = storeHashMap.get_1(storeFrontData.INVENTORYCONTROL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.subStores = storeHashMap.get_1(storeFrontData.SUBSTORES)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.tagLocation = storeHashMap.get_1(storeFrontData.TAGLOCATION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.packageLocation = storeHashMap.get_1(storeFrontData.PACKAGELOCATION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.ftp = storeHashMap.get_1(storeFrontData.FTP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.ftpPath = createPath_2(storeFrontData.FTPPATH, storeHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.ftpUserName = storeHashMap.get_1(storeFrontData.FTPUSERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.ftpPassword = storeHashMap.get_1(storeFrontData.FTPPASSWORD)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testFtp = storeHashMap.get_1(storeFrontData.TESTFTP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testFtpPath = createPath_2(storeFrontData.TESTFTPPATH, storeHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testFtpUserName = storeHashMap.get_1(storeFrontData.TESTFTPUSERNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testFtpPassword = storeHashMap.get_1(storeFrontData.TESTFTPPASSWORD)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeCreated = storeHashMap.get_1(EntryData.getInstance_0().TIMECREATED)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.lastModified = storeHashMap.get_1(EntryData.getInstance_0().LASTMODIFIED)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isNameValid_0():
    if (not StringValidationUtil.getInstance_0().isValidRequired_3(self.name, self.MINSTORENAMELENGTH, self.MAXCHAR)):
        return false
    else:
        var isEscapedCharactersContained = false
        var storeNameEscaped = StringEscapeUtils.escapeHtml3_1(self.name)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (J.s_compareTo_1(self.name, storeNameEscaped) != 0):
            isEscapedCharactersContained = true
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var stringValidationUtil = StringValidationUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var isSpacesContained = false
        if stringValidationUtil.containsSpaces_1(self.name):
            isSpacesContained = true
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (isSpacesContained or isEscapedCharactersContained):
            var hashMap = SpecialCharacterUtil.getHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hashMap.put_2([CommonSeps.getInstance_0().SPACE], self.ONE_EMPTY_STRING_ARRAY)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.name = Replace.new().jinit_Replace_1(hashMap).all_1(self.name)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func isValid_0():
    var valid = true
    valid = isNameValid_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.basketName, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.homeHostName, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(J.d_toString_0(self.homeHostNamePath), self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.hostName, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(J.d_toString_0(self.hostNamePath), self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.testHomeHostName, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(J.d_toString_0(self.testHomeHostNamePath), self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.testHostName, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(J.d_toString_0(self.testHostNamePath), self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(J.d_toString_0(self.imagePath), self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(J.d_toString_0(self.staticPath), self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(J.d_toString_0(self.categoryPath), self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.inventoryControl, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.subStores, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.tagLocation, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.packageLocation, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.ftp, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(J.d_toString_0(self.ftpPath), self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.ftpUserName, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.ftpPassword, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.testFtp, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(J.d_toString_0(self.testFtpPath), self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.testFtpUserName, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidNotRequired_3(self.testFtpPassword, self.MINCHAR, self.MAXCHAR)):
        valid = false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.d_booleanValue_0(valid) == true):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func nameValidationInfo_0():
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(self.name, self.MINCHAR, self.MAXCHAR)):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("Name is invalid. Must be < ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendint_1(self.MAXCHAR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(" and > 0 characters.<br>")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.EMPTY_STRING

func validationInfo_0():
    while true:
        var stringValidationUtil = StringValidationUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(nameValidationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(self.basketName, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1("Basket name is invalid. Must be < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(self.MAXCHAR)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and > 0 characters.<br>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(self.homeHostName, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1("Home host name is invalid. Must be < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(self.MAXCHAR)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and > 0 characters.<br>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(J.d_toString_0(self.homeHostNamePath), self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1("Home host name path is invalid. Must be < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(self.MAXCHAR)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and > 0 characters.<br>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(self.hostName, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1("Host name is invalid. Must be < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(self.MAXCHAR)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and > 0 characters.<br>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(J.d_toString_0(self.hostNamePath), self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1("Host name path is invalid. Must be < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(self.MAXCHAR)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and > 0 characters.<br>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(self.testHomeHostName, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Test home host name is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(J.d_toString_0(self.testHomeHostNamePath), self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Test home host name path is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(self.testHostName, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Test host name is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(J.d_toString_0(self.testHostNamePath), self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Test host name path is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(J.d_toString_0(self.imagePath), self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Image path is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(J.d_toString_0(self.staticPath), self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Static path is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(J.d_toString_0(self.categoryPath), self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Category path is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(self.inventoryControl, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Inventory control is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(self.subStores, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Sub stores is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(self.tagLocation, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Tag location is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidRequired_3(self.packageLocation, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Package location is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(self.ftp, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Ftp is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(J.d_toString_0(self.ftpPath), self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Ftp path is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(self.ftpUserName, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Ftp username is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(self.ftpPassword, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Ftp password is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(self.testFtp, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Test ftp is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(J.d_toString_0(self.testFtpPath), self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Test ftp Path is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(self.testFtpUserName, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Test ftp username is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not stringValidationUtil.isValidNotRequired_3(self.testFtpPassword, self.MINCHAR, self.MAXCHAR)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Test ftp password is invalid. Must be < ") + J.jstr(self.MAXCHAR))) + J.jstrs(" and > 0 characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN82207 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN82207
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Validating Form"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getTestHtmlPath_0():
    return (URLGLOBALS.getTestHtmlPath_0() + getCurrentHostNamePath_0())

func getCurrentHostName_0():
    var location = self.EMPTY_STRING
    if URLGLOBALS.isTestingMode_0():
        location = getTestHostName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        location = getHostName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return location

func getCurrentHostNamePath_0():
    var location = self.EMPTY_STRING
    if URLGLOBALS.isTestingMode_0():
        location = getTestHostNamePath_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        location = getHostNamePath_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return location

func getCurrentHomeHostName_0():
    var location = self.EMPTY_STRING
    if URLGLOBALS.isTestingMode_0():
        location = getTestHomeHostName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        location = getHomeHostName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return location

func getCurrentHomeHostNamePath_0():
    var location = self.EMPTY_STRING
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

func getBasketName_0():
    return self.basketName

func getHomeHostName_0():
    return self.homeHostName

func getHomeHostNamePath_0():
    return J.d_toString_0(self.homeHostNamePath)

func getHostName_0():
    return self.hostName

func getHostNamePath_0():
    return J.d_toString_0(self.hostNamePath)

func getTestHomeHostName_0():
    return self.testHomeHostName

func getTestHomeHostNamePath_0():
    return J.d_toString_0(self.testHomeHostNamePath)

func getTestHostName_0():
    return self.testHostName

func getTestHostNamePath_0():
    return J.d_toString_0(self.testHostNamePath)

func getStaticPath_0():
    return J.d_toString_0(self.staticPath)

func getCategoryPath_0():
    return J.d_toString_0(self.categoryPath)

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
    return J.d_toString_0(self.ftpPath)

func getTestFtpPath_0():
    return J.d_toString_0(self.testFtpPath)

func getTimeCreated_0():
    return self.timeCreated

func getLastModified_0():
    return self.lastModified

func setName_1(value):
    self.name = value

func setBasketName_1(value):
    self.basketName = value

func setHomeHostName_1(value):
    self.homeHostName = value

func setHomeHostNamePath_1(value):
    self.homeHostNamePath = AbPath.new().jinit_AbPath_2(value, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setHostName_1(value):
    self.hostName = value

func setHostNamePath_1(value):
    self.hostNamePath = AbPath.new().jinit_AbPath_2(value, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTestHomeHostName_1(value):
    self.testHomeHostName = value

func setTestHomeHostNamePath_1(value):
    self.testHomeHostNamePath = AbPath.new().jinit_AbPath_2(value, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTestHostName_1(value):
    self.testHostName = value

func setTestHostNamePath_1(value):
    self.testHostNamePath = AbPath.new().jinit_AbPath_2(value, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setImagePath_1(value):
    self.imagePath = AbPath.new().jinit_AbPath_2(value, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setStaticPath_1(value):
    self.staticPath = AbPath.new().jinit_AbPath_2(value, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setCategoryPath_1(value):
    self.categoryPath = AbPath.new().jinit_AbPath_2(value, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSubStores_1(value):
    self.subStores = value

func setTagLocation_1(value):
    self.tagLocation = value

func setPackageLocation_1(value):
    self.packageLocation = value

func setInventoryControl_1(value):
    self.inventoryControl = value

func getPackageLocation_1(value):
    self.packageLocation = value

func setFtp_1(value):
    self.ftp = value

func setFtpUserName_1(value):
    self.ftpUserName = value

func setFtpPassword_1(value):
    self.ftpPassword = value

func setTestFtp_1(value):
    self.testFtp = value

func setTestFtpUserName_1(value):
    self.testFtpUserName = value

func setTestFtpPassword_1(value):
    self.testFtpPassword = value

func setTimeCreated_1(value):
    self.timeCreated = value

func setLastModified_1(value):
    self.lastModified = value

func setFtpPath_1(value):
    self.ftpPath = AbPath.new().jinit_AbPath_2(value, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTestFtpPath_1(value):
    self.testFtpPath = AbPath.new().jinit_AbPath_2(value, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func createDirectories_0():
    var storeAbPath = AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstr(getCurrentHomeHostNamePath_0())), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not self.directory.create_1(storeAbPath)):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not self.directory.create_1(AbPath.new().jinit_AbPath_2((storeAbPath + getCategoryPath_0()), StringUtil.getInstance_0().EMPTY_STRING))):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not self.directory.create_1(AbPath.new().jinit_AbPath_2((storeAbPath + getStaticPath_0()), StringUtil.getInstance_0().EMPTY_STRING))):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func install_2(current, total):
    while true:
        if (not createDirectories_0()):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Unable to create store directories"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.delete_2(0, stringBuffer.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var viewPath = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.delete_2(0, stringBuffer.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(viewPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().INSTALLPATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fromDirectoryAbPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.delete_2(0, stringBuffer.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(viewPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("special")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fromSpecialDirectoryAbPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.delete_2(0, stringBuffer.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(viewPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var toDirectoryAbPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (current == 0):
            if (not self.directory.create_1(toDirectoryAbPath)):
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Unable to create store view directory: ") + J.jstrs(J.d_toString_0(toDirectoryAbPath)))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var viewTotal = J.jdiv(((((int(total * 85) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 100)
        var installTotal = J.jdiv(((((int(total * 93) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 100)
        if (current < viewTotal):
            var file = AbFile.createAbFileFromAbPath_1(fromSpecialDirectoryAbPath)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if file.isDirectory_0():
                var halfViewTotal = J.jdiv(viewTotal, 2)
                if (current < halfViewTotal):
                    installViews_4(fromSpecialDirectoryAbPath, toDirectoryAbPath, current, halfViewTotal)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (current < viewTotal):
                    installViews_4(fromDirectoryAbPath, toDirectoryAbPath, (((int(current - halfViewTotal) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(viewTotal - halfViewTotal) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                installViews_4(fromDirectoryAbPath, toDirectoryAbPath, current, viewTotal)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (current < installTotal):
            installResources_3(fromDirectoryAbPath, (((int(current - viewTotal) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(installTotal - viewTotal) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            installMedia_3(fromDirectoryAbPath, (((int(current - installTotal) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(total - installTotal) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "install()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func installViews_4(fromDirectoryAbPath, toDirectoryAbPath, current, total):
    FileUtil.getInstance_0().copyDirectoryPortion_6(fromDirectoryAbPath, toDirectoryAbPath, true, false, current, total)
    if JThrowable.any_pending and JThrowable.pending != null: return

func installResources_3(fromDirectoryAbPath, current, total):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(J.d_toString_0(fromDirectoryAbPath))
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Resources")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var installCategoryAbPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(URLGLOBALS.getMainPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getCurrentHomeHostNamePath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getCategoryPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var categoryAbPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    FileUtil.getInstance_0().copyDirectoryPortion_6(installCategoryAbPath, categoryAbPath, true, false, current, total)
    if JThrowable.any_pending and JThrowable.pending != null: return

func installMedia_3(fromDirectoryAbPath, current, total):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(J.d_toString_0(fromDirectoryAbPath))
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().TEMPLATEPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("images")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var viewStoreImagesDirectoryAbPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var storeAbPath = AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstr(getCurrentHomeHostNamePath_0())), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    FileUtil.getInstance_0().copyDirectoryPortion_6(viewStoreImagesDirectoryAbPath, storeAbPath, true, false, current, total)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toVector_0():
    var dataVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.homeHostName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(J.d_toString_0(self.homeHostNamePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.hostName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(J.d_toString_0(self.hostNamePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.testHomeHostName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(J.d_toString_0(self.testHomeHostNamePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.testHostName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(J.d_toString_0(self.testHostNamePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(J.d_toString_0(self.imagePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(J.d_toString_0(self.staticPath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(J.d_toString_0(self.categoryPath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.inventoryControl)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var contextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping.new().jinit_ContextConfigurationDomDocumentMapping_1(getContextConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(contextConfigurationDomDocumentMapping.toDomDocumentString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.subStores)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.tagLocation)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.packageLocation)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.ftp)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(J.d_toString_0(self.ftpPath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.ftpUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.ftpPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.testFtp)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(J.d_toString_0(self.testFtpPath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.testFtpUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(self.testFtpPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataVector.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return dataVector

func toHashMap_0():
    var storeFrontData = StoreFrontData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var dataHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.NAME, self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.HOMEHOSTNAME, self.homeHostName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.HOMEHOSTNAMEPATH, J.d_toString_0(self.homeHostNamePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.HOSTNAME, self.hostName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.HOSTNAMEPATH, J.d_toString_0(self.hostNamePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.TESTHOMEHOSTNAME, self.testHomeHostName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.TESTHOMEHOSTNAMEPATH, J.d_toString_0(self.testHomeHostNamePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.TESTHOSTNAME, self.testHostName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.TESTHOSTNAMEPATH, J.d_toString_0(self.testHostNamePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.IMAGEPATH, J.d_toString_0(self.imagePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.STATICPATH, J.d_toString_0(self.staticPath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.CATEGORYPATH, J.d_toString_0(self.categoryPath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.INVENTORYCONTROL, self.inventoryControl)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var contextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping.new().jinit_ContextConfigurationDomDocumentMapping_1(getContextConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.CONFIGURATION, contextConfigurationDomDocumentMapping.toDomDocumentString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.SUBSTORES, self.subStores)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.TAGLOCATION, self.tagLocation)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.PACKAGELOCATION, self.packageLocation)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.FTP, self.ftp)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.FTPPATH, J.d_toString_0(self.ftpPath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.FTPUSERNAME, self.ftpUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.FTPPASSWORD, self.ftpPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.TESTFTP, self.testFtp)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.TESTFTPPATH, J.d_toString_0(self.testFtpPath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.TESTFTPUSERNAME, self.testFtpUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(storeFrontData.TESTFTPPASSWORD, self.testFtpPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    dataHashMap.put_2(EntryData.getInstance_0().LASTMODIFIED, time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return dataHashMap

func getKey_0():
    return getName_0()

func getContextConfigurationInterface_0():
    return self.contextConfigurationInterface

func setContextConfigurationInterface_1(contextConfigurationInterface):
    self.contextConfigurationInterface = contextConfigurationInterface

