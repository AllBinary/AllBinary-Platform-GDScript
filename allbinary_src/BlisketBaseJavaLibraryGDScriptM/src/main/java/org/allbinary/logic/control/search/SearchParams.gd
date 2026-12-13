# Generated Code Do Not Modify
# package org.allbinary.logic.control.search
class_name SearchParams
extends JObject

const jinterfaces_SearchParams = " "
const jclassname_SearchParams = "org.allbinary.logic.control.search.SearchParams"
var columnsAndSearchValues = null
var order = null
var sortBy = null
var listLength = null
var startPage = null
var endPage = null

func jfields_SearchParams():
    return self

func jinit_SearchParams_1(request):
    super.jinit_JObject_0()
    self.jfields_SearchParams()
    self.columnsAndSearchValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setLength_1(request.getParameter_1(SearchData.LENGTH))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setOrder_1(request.getParameter_1(SearchData.ORDER))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var page = request.getParameter_1(SearchData.PAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setStartPage_1(page)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setEndPage_1(page)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setSortBy_1(request.getParameter_1(SearchData.SORTBY))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var index = 0
    var columnName = request.getParameter_1((J.jstr(SearchData.COLUMNNAME) + J.jstrs("[0]")))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var columnValue = request.getParameter_1((J.jstr(SearchData.COLUMNVALUE) + J.jstrs("[0]")))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while (columnName != null):
        add_2(columnName, columnValue)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        index = J.jint(index + 1)
        columnName = request.getParameter_1((J.jstrs((J.jstrs((J.jstr(SearchData.COLUMNNAME) + J.jstrs("["))) + J.jstr(index))) + J.jstrs("]")))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        columnValue = request.getParameter_1((J.jstrs((J.jstrs((J.jstr(SearchData.COLUMNVALUE) + J.jstrs("["))) + J.jstr(index))) + J.jstrs("]")))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func add_2(column, value):
    self.columnsAndSearchValues.put_2(column, value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setOrder_1(value):
    self.order = value

func setSortBy_1(value):
    self.sortBy = value

func setLength_1(value):
    self.listLength = value

func setStartPage_1(value):
    self.startPage = value

func setEndPage_1(value):
    self.endPage = value

func get_0():
    return self.columnsAndSearchValues

func getOrder_0():
    return self.order

func getSortBy_0():
    return self.sortBy

func getLength_0():
    return self.listLength

func getLengthInt_0():
    if (self.listLength != null):
        return self.listLength
    else:
        return 0
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getStartPage_0():
    return self.startPage

func getEndPage_0():
    return self.endPage

func getStartPageInt_0():
    if (self.startPage != null):
        return self.startPage
    else:
        return 0
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getEndPageInt_0():
    if (self.endPage != null):
        return self.endPage
    else:
        return 0
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getParamsNode_1(document):
    var paramsNode = ModDomHelper.createNameValueNodes_3(document, SearchData.PARAMS, SearchData.PARAMS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paramsNode.appendChild_1(getFieldsNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paramsNode.appendChild_1(getOrderNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paramsNode.appendChild_1(getSortByNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paramsNode.appendChild_1(getLengthNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return paramsNode

func getFieldsNode_1(document):
    var fieldsNode = ModDomHelper.createNameValueNodes_3(document, SearchData.FIELDS, J.d_toString_0(self.columnsAndSearchValues.size_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var set = self.columnsAndSearchValues.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var searchValueArray = set.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(searchValueArray)
    if true:
        var index = 0
        while (index < size):
            var key = searchValueArray[index]
            var searchValue = self.columnsAndSearchValues.get_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            fieldsNode.appendChild_1(ModDomHelper.createNameValueNodes_4(document, SearchData.FIELD, key, ToDomHelper.convertNull_1(searchValue)))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return fieldsNode

func getOrderNode_1(document):
    return ModDomHelper.createNameValueNodes_3(document, SearchData.ORDER, ToDomHelper.convertNull_1(getOrder_0()))

func getSortByNode_1(document):
    return ModDomHelper.createNameValueNodes_3(document, SearchData.SORTBY, ToDomHelper.convertNull_1(getSortBy_0()))

func getLengthNode_1(document):
    return ModDomHelper.createNameValueNodes_3(document, SearchData.LENGTH, ToDomHelper.convertNull_1(getLength_0()))

