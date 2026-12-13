# Generated Code Do Not Modify
# package org.allbinary.logic.string
class_name SpecialCharacterUtil
extends JObject

const jinterfaces_SpecialCharacterUtil = " "
const jclassname_SpecialCharacterUtil = "org.allbinary.logic.string.SpecialCharacterUtil"

func jfields_SpecialCharacterUtil():
    return self

func jinit_SpecialCharacterUtil_0():
    super.jinit_JObject_0()
    self.jfields_SpecialCharacterUtil()
    return self

static func getHashMap_0():
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var commonPhoneStrings = CommonPhoneStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("!", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("@", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(commonPhoneStrings.POUND, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("$", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("%", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("^", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(commonSeps.AMPERSAND, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(commonPhoneStrings.STAR, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(commonSeps.PARENTHESIS_OPEN, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(commonSeps.PARENTHESIS_CLOSE, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(commonSeps.DASH, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(commonSeps.UNDERSCORE, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(MathData.getInstance_0().PLUS, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(commonSeps.EQUALS, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("\\", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("|", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(AbPathData.getInstance_0().EXTENSION_SEP, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(",", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("<", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(">", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("?", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(AbPathData.getInstance_0().SEPARATOR, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("~", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2("`", stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

