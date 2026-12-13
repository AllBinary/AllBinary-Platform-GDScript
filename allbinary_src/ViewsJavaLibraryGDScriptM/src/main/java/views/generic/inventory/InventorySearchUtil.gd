# Generated Code Do Not Modify
# package views.generic.inventory
class_name InventorySearchUtil
extends JObject

const jinterfaces_InventorySearchUtil = " "
const jclassname_InventorySearchUtil = "views.generic.inventory.InventorySearchUtil"
var logUtil = null
var commonStrings = null
var commonPhoneStrings = null
var basicItemData = null
static var instance = null
static func jget_instance():
    jclinit_InventorySearchUtil()
    return instance
static func jset_instance(value):
    jclinit_InventorySearchUtil()
    instance = value
    return value

static var jclinitstate_InventorySearchUtil = false
static func jclinit_InventorySearchUtil():
    if jclinitstate_InventorySearchUtil:
        return
    jclinitstate_InventorySearchUtil = true
    instance = InventorySearchUtil.new().jinit_InventorySearchUtil_0()

func jfields_InventorySearchUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.commonPhoneStrings = CommonPhoneStrings.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_InventorySearchUtil_0():
    jclinit_InventorySearchUtil()
    super.jinit_JObject_0()
    self.jfields_InventorySearchUtil()
    return self

static func getInstance_0():
    jclinit_InventorySearchUtil()
    return InventorySearchUtil.instance

func getBasicItemIdColumn_1(searchRequest):
    var inventoryEntityInterface = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontInterface = searchRequest.getStoreFront_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var inventorySearchUtil = InventoryColumnUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var column = inventorySearchUtil.getColumnWhereLike_3(inventoryEntityInterface, storeFrontInterface.getCategoryPath_0(), self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING):
        self.logUtil.putF_3((J.jstrs("Number Of Items Found: ") + J.jstr(column.size_0())), self, "search")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var subStoreVector = storeFrontInterface.getSubStores_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = subStoreVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var subStore = subStoreVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var substoreIdColumn = inventorySearchUtil.getColumnWhereLike_3(inventoryEntityInterface, subStore, self.basicItemData.ID)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            column.addAllList_1(substoreIdColumn)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING):
        self.logUtil.putF_3((J.jstrs("Number Of Items Found Including SubStores: ") + J.jstr(column.size_0())), self, "search")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return column

func getNoResults_2(viewDocumentInterface, inventoryNode):
    inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), SearchData.TOTAL_NUMBER_PAGES, self.commonPhoneStrings.ZERO))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), SearchData.TOTAL_NUMBER_ITEMS, self.commonPhoneStrings.ZERO))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var success = XmlDocumentHelper.toString_1(viewDocumentInterface.getDoc_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING):
        self.logUtil.putF_3((J.jstrs("No Results Xml: ") + J.jstrs(success)), self, "search")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return success

func search_3(abeClientInformation, searchRequest, column):
    while true:
        var inventoryEntityInterface = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var searchParams = searchRequest.getParams_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var startPage = J.d_intValue_0(searchParams.getStartPageInt_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var endPage = J.d_intValue_0(searchParams.getEndPageInt_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var pageLength = J.d_intValue_0(searchParams.getLengthInt_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var savedPagesInRange = 0
        var columnValueHashMap = searchParams.get_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyword = Replace.new().jinit_Replace_2("-", CommonSeps.getInstance_0().SPACE).all_1(columnValueHashMap.get_1(self.basicItemData.KEYWORDS))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if StringValidationUtil.getInstance_0().isEmpty_1(keyword):
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (startPage >= 0):
            if (pageLength == 0):
                pageLength = SearchData.DEFAULT_PAGE_LENGTH
            var MAXPAGES = 100
            var productListingPages = J.jnewarray(MAXPAGES, null)
            var documents = J.jnewarray(MAXPAGES, null)
            var inventoryNodes = J.jnewarray(MAXPAGES, null)
            keyword = J.s_toUpperCase_0(keyword)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var lastPage = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var numberOfResultsOnCurrentPage = 0
            var numberOfResults = 0
            var viewDocumentInterface = TransformStoreDocumentFactory.getInstance_1(searchRequest)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var inventoryNode = viewDocumentInterface.getDoc_0().createElement_1(InventoryData.INVENTORY)
            if JThrowable.any_pending and JThrowable.pending != null: break
            viewDocumentInterface.getBaseNode_0().appendChild_1(inventoryNode)
            if JThrowable.any_pending and JThrowable.pending != null: break
            inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), SearchData.PAGE, J.d_toString_0(startPage)))
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (searchRequest.getFileBaseName_0() != null):
                inventoryNode.appendChild_1(searchRequest.getFileBaseNameNode_1(viewDocumentInterface.getDoc_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var currentPage = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var size = column.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < size):
                    var product = J.jnewstring(column.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var itemInterface = inventoryEntityInterface.getItem_1(product)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var keywords = itemInterface.getKeywords_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    keywords = J.s_toUpperCase_0(keywords)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(keywords, keyword) != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                        if (((((int(currentPage + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= startPage) and ((((int(currentPage + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= endPage)):
                            var itemNode = BasicItemView.new().jinit_BasicItemView_2(itemInterface, BasicArrayListD.new().jinit_BasicArrayListD_0()).toXmlNode_1(viewDocumentInterface.getDoc_0())
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            itemNode.appendChild_1(ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), BasketData.ITEMTOTALINBASKET, self.commonPhoneStrings.ONE))
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            inventoryNode.appendChild_1(itemNode.cloneNode_1(true))
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        currentPage = (((int((J.jdiv(((((int(numberOfResults + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), pageLength)) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        numberOfResultsOnCurrentPage = J.jint(numberOfResultsOnCurrentPage + 1)
                        if (lastPage < currentPage):
                            if ((currentPage >= startPage) and (currentPage <= endPage)):
                                inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, J.d_toString_0(numberOfResultsOnCurrentPage)))
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                documents[currentPage] = viewDocumentInterface.getDoc_0()
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                inventoryNodes[currentPage] = inventoryNode
                                savedPagesInRange = J.jint(savedPagesInRange + 1)
                                viewDocumentInterface = TransformStoreDocumentFactory.getInstance_1(searchRequest)
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                inventoryNode = viewDocumentInterface.getDoc_0().createElement_1(InventoryData.INVENTORY)
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                viewDocumentInterface.getBaseNode_0().appendChild_1(inventoryNode)
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), SearchData.PAGE, J.d_toString_0((((int(currentPage + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                if (searchRequest.getFileBaseName_0() != null):
                                    inventoryNode.appendChild_1(searchRequest.getFileBaseNameNode_1(viewDocumentInterface.getDoc_0()))
                                    if JThrowable.any_pending and JThrowable.pending != null: break
                                if JThrowable.any_pending and JThrowable.pending != null: break
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            lastPage = currentPage
                            numberOfResultsOnCurrentPage = 0
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        numberOfResults = J.jint(numberOfResults + 1)
                        if (lastPage >= (((int(MAXPAGES - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                            break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((numberOfResultsOnCurrentPage > 0) and ((((((int(currentPage + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= startPage) and ((((int(currentPage + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= endPage)))):
                inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(viewDocumentInterface.getDoc_0(), SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, J.d_toString_0((((int(numberOfResultsOnCurrentPage - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                if JThrowable.any_pending and JThrowable.pending != null: break
                documents[(((int(lastPage + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = viewDocumentInterface.getDoc_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                inventoryNodes[(((int(lastPage + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = inventoryNode
                savedPagesInRange = J.jint(savedPagesInRange + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (numberOfResultsOnCurrentPage > 0):
                lastPage = J.jint(lastPage + 1)
            if (endPage > (((int(MAXPAGES - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                endPage = (((int(MAXPAGES - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if true:
                var index = startPage
                while (index <= endPage):
                    if (index <= lastPage):
                        var tempDocument = documents[index]
                        inventoryNodes[index].appendChild_1(ModDomHelper.createNameValueNodes_3(tempDocument, SearchData.TOTAL_NUMBER_PAGES, J.d_toString_0((((int(lastPage + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inventoryNodes[index].appendChild_1(ModDomHelper.createNameValueNodes_3(tempDocument, SearchData.TOTAL_NUMBER_ITEMS, J.d_toString_0(numberOfResults)))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if true:
                            var pageIndex = 0
                            while (pageIndex <= lastPage):
                                stringBuffer.delete_2(0, stringBuffer.length_0())
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                stringBuffer.append_1(searchRequest.getFileBaseName_0())
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                if (stringBuffer.length_0() > 0):
                                    if (pageIndex != 0):
                                        stringBuffer.append_1(Integer.toString_1(pageIndex))
                                        if JThrowable.any_pending and JThrowable.pending != null: break
                                    if JThrowable.any_pending and JThrowable.pending != null: break
                                    inventoryNodes[index].appendChild_1(ModDomHelper.createNameValueNodes_4(tempDocument, SearchData.PAGE_INFO, Integer.toString_1(pageIndex), J.d_toString_0(stringBuffer)))
                                    if JThrowable.any_pending and JThrowable.pending != null: break
                                else:
                                    inventoryNodes[index].appendChild_1(ModDomHelper.createNameValueNodes_4(tempDocument, SearchData.PAGE_INFO, Integer.toString_1(pageIndex), SearchData.SEARCH))
                                    if JThrowable.any_pending and JThrowable.pending != null: break
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                pageIndex = J.jint(pageIndex + 1)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        var success = XmlDocumentHelper.toString_1(tempDocument)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        productListingPages[index] = StoreTransformer.new().jinit_StoreTransformer_2(abeClientInformation, TransformInfoHttpSearch.new().jinit_TransformInfoHttpSearch_1(searchRequest)).translate_1(success)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (savedPagesInRange == 0):
                var result = getNoResults_2(viewDocumentInterface, inventoryNode)
                if JThrowable.any_pending and JThrowable.pending != null: break
                productListingPages[0] = StoreTransformer.new().jinit_StoreTransformer_2(abeClientInformation, TransformInfoHttpSearch.new().jinit_TransformInfoHttpSearch_1(searchRequest)).translate_1(result)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return productListingPages
        else:
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "search", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

