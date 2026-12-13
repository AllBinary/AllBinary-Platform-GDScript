# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.visitor
class_name BooleanFileVisitor
extends JObject

const jinterfaces_BooleanFileVisitor = " VisitorInterface "
const jclassname_BooleanFileVisitor = "org.allbinary.logic.io.file.visitor.BooleanFileVisitor"
var commonStrings = null
var filterStringBasicArrayList = null

func jfields_BooleanFileVisitor():
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_BooleanFileVisitor_1(filterStringBasicArrayList):
    super.jinit_JObject_0()
    self.jfields_BooleanFileVisitor()
    setFilterStringBasicArrayList_1(filterStringBasicArrayList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    PreLogUtil.put_3((J.jstrs("Filter BasicArrayList: ") + J.jstrs(J.d_toString_0(getFilterStringBasicArrayList_0()))), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func visit_1_Object(anyType):
    return visit_1_AbFile(anyType)

func visit_1_AbFile(file):
    var list = getFilterStringBasicArrayList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nextFileFilterString = null
    if true:
        var index = 0
        while (index < size):
            nextFileFilterString = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if visit_2(file, nextFileFilterString).booleanValue_0():
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return false

func getFilterStringBasicArrayList_0():
    return self.filterStringBasicArrayList

func setFilterStringBasicArrayList_1(filterStringBasicArrayList):
    self.filterStringBasicArrayList = filterStringBasicArrayList

func visit_2(file, fileNameString):
    return false

