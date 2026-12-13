# Generated Code Do Not Modify
# package admin.taghelpers
class_name CategoryRequestHelper
extends ModifyTable

const jinterfaces_CategoryRequestHelper = " "
const jclassname_CategoryRequestHelper = "admin.taghelpers.CategoryRequestHelper"
var logUtil = null
var pageContext = null
var hashMap = null
var request = null
var categoryLoaderInterface = null
var categoryInterface = null
var childCategoryInterface = null
var transformInfoInterface = null
static var categoryRequest = null
static func jget_categoryRequest():
    jclinit_CategoryRequestHelper()
    return categoryRequest
static func jset_categoryRequest(value):
    jclinit_CategoryRequestHelper()
    categoryRequest = value
    return value

static var jclinitstate_CategoryRequestHelper = false
static func jclinit_CategoryRequestHelper():
    if jclinitstate_CategoryRequestHelper:
        return
    jclinitstate_CategoryRequestHelper = true
    categoryRequest = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("<").append_1(CategoryData.getInstance_0().REQUEST).append_1(">"))

func jfields_CategoryRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CategoryRequestHelper_2(hashMap, pageContext):
    jclinit_CategoryRequestHelper()
    super.jinit_ModifyTable_0()
    self.jfields_CategoryRequestHelper()
    while true:
        self.request = pageContext.getRequest_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.pageContext = pageContext
        self.hashMap = hashMap
        getXmlData_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "CategoryRequestHelper()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getXmlData_0():
    while true:
        var map = self.request.getParameterMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryData = CategoryData.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keys = map.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyArray = keys.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(keyArray)
        if (size > 0):
            var xmlRequest = keyArray[0]
            var index = 1
            while ((index < size) and (not J.s_startsWith_1(xmlRequest, CategoryRequestHelper.categoryRequest))):
                xmlRequest = keyArray[index]
                if J.s_startsWith_1(xmlRequest, CategoryRequestHelper.categoryRequest):
                    break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
                self.logUtil.putF_3(xmlRequest, self, "getXmlData()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var document = DomDocumentHelper.create_1(xmlRequest)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var requestNode = DomSearchHelper.getNode_2(categoryData.REQUEST, document.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
                self.logUtil.putF_3(XmlDocumentHelper.toString_1(document), self, "getXmlData()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            setCategoryLoader_1(requestNode)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var parentCategoryNode = DomSearchHelper.getNode_2(categoryData.PARENT, requestNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var categoryNode = DomSearchHelper.getNode_2(categoryData.NAME, parentCategoryNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.categoryInterface = StoreCategoryFactory.new().jinit_StoreCategoryFactory_1(self.transformInfoInterface).getRootInstanceFromNode_1(categoryNode)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.categoryInterface = self.categoryLoaderInterface.get_1(self.categoryInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
                self.categoryInterface.log_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3("Loaded Parent Category", self, "getXmlData()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var childCategoryNode = DomSearchHelper.getNodeNoThrow_2(categoryData.NAME, requestNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (childCategoryNode != null):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
                    self.logUtil.putF_3("Loading Child Category", self, "getXmlData()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.childCategoryInterface = StoreCategoryFactory.new().jinit_StoreCategoryFactory_1(self.transformInfoInterface).getInstance_1(childCategoryNode)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
                    self.childCategoryInterface.log_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3("Loaded Child Category", self, "getXmlData()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.childCategoryInterface = self.categoryInterface
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getXmlData()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setCategoryLoader_1(requestNode):
    var storeNameNode = DomSearchHelper.getNode_2(StoreFrontData.getInstance_0().NAME, requestNode.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (storeNameNode != null):
        var storeName = DomNodeHelper.getTextNodeValue_1(storeNameNode)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (storeName != null):
            var storeFrontInterface = StoreFrontFactory.getInstance_1(storeName)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.transformInfoInterface = TransformInfoBasic.new().jinit_TransformInfoBasic_3(storeFrontInterface, self.hashMap, self.pageContext)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (self.transformInfoInterface == null):
                JThrowable.jraise(Exception.new().jinit_Exception_1("TransformInfo null"))
                return
            if JThrowable.any_pending and JThrowable.pending != null: return
            var storeCategoryFactory = StoreCategoryFactory.new().jinit_StoreCategoryFactory_1(self.transformInfoInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.categoryLoaderInterface = CategoryLoaderFactory.getInstance_1(storeCategoryFactory)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Store Name Error: ") + J.jstrs(storeName))))
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func insert_0():
    while true:
        var success = "Successfully Added the following to the Category table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3("inserting", self, "insert()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.categoryLoaderInterface.insert_2(self.categoryInterface, self.childCategoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "insert()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to add item to Category"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "insert()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func delete_0():
    while true:
        var success = (J.jstrs((J.jstrs((J.jstrs("Successfully Removed ") + J.jstr(CategoryData.getInstance_0().NAME))) + J.jstrs("="))) + J.jstr(self.childCategoryInterface.getPath_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3("Deleting", self, "delete()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.categoryLoaderInterface.delete_2(self.categoryInterface, self.childCategoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "delete()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        while true:
            var error = (J.jstrs("Failed to remove category: ") + J.jstr(self.childCategoryInterface.getPath_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
                self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "delete()", e)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return error
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e2 = JThrowable.take()
            var error = "Failed to remove category and show the path of the failed category"
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
                self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "delete()", e2)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return error
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func viewCategory_0():
    while true:
        var document = CategoryComponent.new().jinit_CategoryComponent_1(self.childCategoryInterface).toXmlDoc_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var xmlString = XmlDocumentHelper.toString_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(xmlString, self, "viewCategory()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return xmlString
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to get Category"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "viewCategory()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func viewCategories_0():
    while true:
        var success = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "viewCategories()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view Categories table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "viewCategories()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_0():
    while true:
        var success = "New Item Successfully added"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to add Item"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

