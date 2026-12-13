# Generated Code Do Not Modify
# package views.generic.inventory
class_name InventorySearchLoopInfo
extends JObject

const jinterfaces_InventorySearchLoopInfo = " "
const jclassname_InventorySearchLoopInfo = "views.generic.inventory.InventorySearchLoopInfo"
var lastPage = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
var currentPage = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
var numberOfResultsOnCurrentPage = 0
var numberOfResults = 0
var CURRENT = "current: "
var NUM = " num: "
var LAST = " last: "

func jfields_InventorySearchLoopInfo():
    return self

func jinit_InventorySearchLoopInfo_0():
    super.jinit_JObject_0()
    self.jfields_InventorySearchLoopInfo()
    return self

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.CURRENT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(self.currentPage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.NUM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(self.numberOfResults)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.LAST)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(self.lastPage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

