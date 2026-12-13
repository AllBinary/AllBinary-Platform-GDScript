# Generated Code Do Not Modify
# package views.generic.inventory
class_name InventorySearch
extends JObject

const jinterfaces_InventorySearch = " InventoryViewSearchInterface "
const jclassname_InventorySearch = "views.generic.inventory.InventorySearch"
var logUtil = null
var commonStrings = null
var basicItemData = null
var searchRequest = null

func jfields_InventorySearch():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_InventorySearch_1(searchRequest):
    super.jinit_JObject_0()
    self.jfields_InventorySearch()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.searchRequest = searchRequest
    return self

func searchSingleStaticPage_0():
    while true:
        var storeFront = self.searchRequest.getStoreFront_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var searchParams = self.searchRequest.getParams_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var columnValueHashMap = searchParams.get_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var file = StaticPagesEntity.new().jinit_StaticPagesEntity_0().getFile_2(storeFront.getName_0(), Replace.new().jinit_Replace_2("-", CommonSeps.getInstance_0().SPACE).all_1(columnValueHashMap.get_1(self.basicItemData.KEYWORDS)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if StringValidationUtil.getInstance_0().isEmpty_1(file):
            return J.jnil()
        else:
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(storeFront.getCurrentHostName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(storeFront.getCurrentHostNamePath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(storeFront.getStaticPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(file)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.searchRequest.getParams_0().getEndPage_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(AbPathData.getInstance_0().EXTENSION_SEP)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(InputOutputTypeData.getInstance_0().DEFAULT)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var filePath = Replace.new().jinit_Replace_2(CommonSeps.getInstance_0().SPACE, "%20").all_1(J.d_toString_0(stringBuffer))
            if JThrowable.any_pending and JThrowable.pending != null: break
            return filePath
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "searchSingleStaticPage", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(Exception.new().jinit_Exception_1("Failed retrieve Single Product Page Static"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func searchSingleDynamicPage_0():
    while true:
        var str = search_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69858 = str[J.d_intValue_0(self.searchRequest.getParams_0().getStartPageInt_0())]
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69858
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "searchSingleDynamicPage", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(Exception.new().jinit_Exception_1("Failed retrieve Single Product Page Dynamically"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func search_0():
    var abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var inventorySearchUtil = InventorySearchUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = inventorySearchUtil.getBasicItemIdColumn_1(self.searchRequest)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return inventorySearchUtil.search_3(abeClientInformation, self.searchRequest, vector)

func getProduct_1(product):
    var abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return InventorySearchProductUtil.getInstance_0().getProduct_3(abeClientInformation, self.searchRequest, product)

