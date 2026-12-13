# Generated Code Do Not Modify
# package views.admin.inventory.listings
class_name ProductListing
extends JObject

const jinterfaces_ProductListing = " ProductListingInterface "
const jclassname_ProductListing = "views.admin.inventory.listings.ProductListing"
var logUtil = null
var directory = null
var basicItemData = null
var storeFronts = null
var staticPages = null
var inventory = null
var searchRequest = null
var INVENTORY = ".InventoryView"

func jfields_ProductListing():
    self.logUtil = LogUtil.getInstance_0()
    self.directory = Directory.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_ProductListing_1(searchRequest):
    super.jinit_JObject_0()
    self.jfields_ProductListing()
    self.searchRequest = searchRequest
    self.storeFronts = StoreFrontsEntity.new().jinit_StoreFrontsEntity_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.staticPages = StaticPagesEntity.new().jinit_StaticPagesEntity_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.inventory = InventoryEntity.new().jinit_InventoryEntity_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getHashSet_1(storeFront):
    var inventoryColumnUtil = InventoryColumnUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keywords = inventoryColumnUtil.getColumnWhereLike_3(self.inventory, storeFront.getCategoryPath_0(), self.basicItemData.KEYWORDS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var subStoreVector = storeFront.getSubStores_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = subStoreVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var subStore = subStoreVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var substoreKeywords = inventoryColumnUtil.getColumnWhereLike_3(self.inventory, (J.jstrs(AbPathData.getInstance_0().SEPARATOR) + J.jstrs(subStore)), self.basicItemData.CATEGORY)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            keywords.addAllList_1(substoreKeywords)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var uniqueTokens = UniqueTokens.new().jinit_UniqueTokens_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keywordHashSet = uniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens_1(keywords)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return keywordHashSet

func savePage_2(file, data):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().STATICPAGEGENERATIONLOGGING):
        self.logUtil.putF_3((J.jstrs("Creating File: ") + J.jstrs(file)), self, "generateAll()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var newFile = AbFile.createAbFile_1(file)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if newFile.exists_0():
        newFile.delete_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    newFile.createNewFile_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if newFile.exists_0():
        var idOutData = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(newFile)
        if JThrowable.any_pending and JThrowable.pending != null: return
        idOutData.writeBytes_1(data)
        if JThrowable.any_pending and JThrowable.pending != null: return
        idOutData.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        StreamUtil.getInstance_0().close_1(idOutData)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().STATICPAGEGENERATIONLOGGING):
            self.logUtil.putF_3((J.jstrs("Wrote Total Bytes: ") + J.jstr(newFile.length_0())), self, "generateAll()")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Could Not Create: ") + J.jstrs(file))))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func create_4(keywordData, keywordFilenameHashMap, vector, staticPath):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var hashMap = SpecialCharacterUtil.getHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    hashMap.put_2(CommonSeps.getInstance_0().SPACE, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var pageName = Replace.new().jinit_Replace_1(hashMap).all_1(keywordData)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var searchParams = self.searchRequest.getParams_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    searchParams.add_2(self.basicItemData.KEYWORDS, keywordData)
    if JThrowable.any_pending and JThrowable.pending != null: return
    searchParams.setStartPage_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.searchRequest.setParams_1(searchParams)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.searchRequest.setFileBaseName_1(pageName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var inventorySearchUtil = InventorySearchUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var productListingPages = inventorySearchUtil.search_3(abeClientInformation, self.searchRequest, vector)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < J.jlen(productListingPages)):
            if (productListingPages[index] == null):
                break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().STATICPAGEGENERATIONLOGGING):
                self.logUtil.putF_3((J.jstrs("Saving Listing: ") + J.jstr(index)), self, "generateAll()")
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            var indexStr = StringUtil.getInstance_0().EMPTY_STRING
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (index > 0):
                indexStr = J.d_toString_0(index)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            keywordFilenameHashMap.put_2(keywordData, (J.jstrs(pageName) + J.jstrs(indexStr)))
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(J.d_toString_0(staticPath))
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(pageName)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(indexStr)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(AbPathData.getInstance_0().EXTENSION_SEP)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(InputOutputTypeData.getInstance_0().DEFAULT)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var file = J.d_toString_0(stringBuffer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (not self.directory.create_1(staticPath)):
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Could Not Create Directory: ") + J.jstr(staticPath))))
                return
            if JThrowable.any_pending and JThrowable.pending != null: return
            savePage_2(file, productListingPages[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addStaticPageInfoToDatabase_2(storeFront, keywordFilenameHashMap):
    var keywordHashSet = keywordFilenameHashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var keywordArray = keywordHashSet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(keywordArray)
    if true:
        var index = 0
        while (index < size):
            var insertVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var keywordData = keywordArray[index]
            var fileName = keywordFilenameHashMap.get_1(keywordData)
            if JThrowable.any_pending and JThrowable.pending != null: return
            insertVector.add_1(storeFront.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            insertVector.add_1(keywordData)
            if JThrowable.any_pending and JThrowable.pending != null: return
            insertVector.add_1(fileName)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.staticPages.insert_1(insertVector)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func generateAll_0():
    while true:
        var storeFront = self.searchRequest.getStoreFront_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(storeFront.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(storeFront.getStaticPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var staticPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().STATICPAGEGENERATIONLOGGING):
            self.logUtil.putF_3((J.jstrs("Store Static Pages Path: ") + J.jstr(staticPath)), self, "generateAll()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keywordHashSet = getHashSet_1(storeFront)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keywordArray = keywordHashSet.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(keywordArray)
        var keywordFilenameHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (size == 0):
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Products For ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(storeFront.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" Store Not Found")
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN74653 = J.d_toString_0(stringBuffer)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN74653
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inventorySearchUtil = InventorySearchUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var vector = inventorySearchUtil.getBasicItemIdColumn_1(self.searchRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var keywordData = keywordArray[index]
                if (J.s_length_0(keywordData) > 1):
                    create_4(keywordData, keywordFilenameHashMap, vector, staticPath)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        addStaticPageInfoToDatabase_2(storeFront, keywordFilenameHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.delete_2(0, stringBuffer.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Static Files Generated Successfully For ")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(storeFront.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(" it used packages ")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(storeFront.getPackageLocation_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.INVENTORY)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN75252 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN75252
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func generateAll_1(storeName):
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (storeName != null):
            if (J.s_compareTo_1(storeName, GLOBALS2.GENERATEALLSTORES) != 0):
                self.searchRequest.setStoreFront_1(self.storeFronts.getStoreFrontInterface_1(storeName))
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(generateAll_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("<br />")
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                var storeFrontVector = self.storeFronts.getStoreFrontNames_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var size = storeFrontVector.size_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if true:
                    var index = 0
                    while (index < size):
                        storeName = storeFrontVector.get_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.searchRequest.setStoreFront_1(self.storeFronts.getStoreFrontInterface_1(storeName))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(generateAll_0())
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1("<br />")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        index = J.jint(index + 1)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            return "Generation Failed No Store Specified<br/>"
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("All Static Pages Generated<br/>")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN76001 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN76001
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

