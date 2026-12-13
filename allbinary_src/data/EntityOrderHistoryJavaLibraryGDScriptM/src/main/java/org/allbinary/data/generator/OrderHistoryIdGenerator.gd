# Generated Code Do Not Modify
# package org.allbinary.data.generator
class_name OrderHistoryIdGenerator
extends UniqueIdGenerator

const jinterfaces_OrderHistoryIdGenerator = " "
const jclassname_OrderHistoryIdGenerator = "org.allbinary.data.generator.OrderHistoryIdGenerator"
var IDFILE = "orderhistoryId"

func jfields_OrderHistoryIdGenerator():
    return self

func jinit_OrderHistoryIdGenerator_0():
    super.jinit_UniqueIdGenerator_0()
    self.jfields_OrderHistoryIdGenerator()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(URLGLOBALS.getMainPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PATH_GLOBALS.getInstance_0().INIT_PATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.IDFILE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(UniqueIdGenerator.EXT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    super.setFile_2(J.d_toString_0(stringBuffer), self.IDFILE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

