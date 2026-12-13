# Generated Code Do Not Modify
# package org.allbinary.logic.string.regex.replace
class_name Replace
extends JObject

const jinterfaces_Replace = " "
const jclassname_Replace = "org.allbinary.logic.string.regex.replace.Replace"
var logUtil = null
var j2seUtil = null
var REPLACERS_ = "Replacers: "
var ALL = "all"
var FOUND_KEY = "found key total: "
var hashMap = null

func jfields_Replace():
    self.logUtil = LogUtil.getInstance_0()
    self.j2seUtil = J2SEUtil.getInstance_0()
    return self

func jinit_Replace_2_String_String(key, value):
    super.jinit_JObject_0()
    self.jfields_Replace()
    self.hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.hashMap.put_2([key], [value])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Replace_2_StringArr_StringArr(keys, values):
    super.jinit_JObject_0()
    self.jfields_Replace()
    self.hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.hashMap.put_2(keys, values)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Replace_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_Replace()
    self.hashMap = hashMap
    return self

func all_1(replace):
    return upTo_2(replace, Integer.MIN_VALUE)

func upTo_2(replace, total):
    var newStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var totalNumberOfReplaces = 0
    var keys = null
    var values = null
    var keyArray = self.j2seUtil.getHashMapAsArray_1(self.hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(keyArray)
    if true:
        var index2 = 0
        while (index2 < size):
            keys = keyArray[index2]
            values = self.hashMap.get_1(keys)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var foundTotal = 0
            var index = 0
            var nextKey = null
            var end = 0
            var nextSecondKey = null
            var begin2 = 0
            while (index < J.s_length_0(replace)):
                var begin = J.s_indexOf_2(replace, keys[0], index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (begin != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    foundTotal = foundTotal + 1
                    if (J.jrem(foundTotal, 100) == 0):
                        System.out.println_1((J.jstrs(self.FOUND_KEY) + J.jstr(foundTotal)))
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    nextKey = keys[0]
                    end = (((int(begin + J.s_length_0(nextKey)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    newStringBuffer.delete_2(0, newStringBuffer.length_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    newStringBuffer.append_1(J.s_substring_2(replace, 0, begin))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    newStringBuffer.append_1(values[0])
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    index = newStringBuffer.length_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    newStringBuffer.append_1(J.s_substring_2(replace, end, J.s_length_0(replace)))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    replace = J.d_toString_0(newStringBuffer)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if (J.jlen(keys) > 1):
                        nextSecondKey = keys[1]
                        begin2 = J.s_indexOf_2(replace, nextSecondKey, index)
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        if (begin2 != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                            var end2 = (((int(begin2 + J.s_length_0(nextSecondKey)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            newStringBuffer.delete_2(0, newStringBuffer.length_0())
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            newStringBuffer.append_1(J.s_substring_2(replace, 0, begin2))
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            newStringBuffer.append_1(values[1])
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            index = newStringBuffer.length_0()
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            newStringBuffer.append_1(J.s_substring_2(replace, end2, J.s_length_0(replace)))
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            replace = J.d_toString_0(newStringBuffer)
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    totalNumberOfReplaces = J.jint(totalNumberOfReplaces + 1)
                    if ((total != Integer.MIN_VALUE) and (totalNumberOfReplaces >= total)):
                        break
                else:
                    break
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index2 = J.jint(index2 + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (totalNumberOfReplaces > 0):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().REPLACE):
            self.logUtil.putF_3((J.jstrs("Total Number Of Replaces: ") + J.jstr(totalNumberOfReplaces)), self, self.ALL)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return replace

func line_1(replace):
    var newStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var totalNumberOfReplaces = 0
    var key = null
    var value = null
    var keyArray = self.j2seUtil.getHashMapAsArray_1(self.hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(keyArray)
    if true:
        var index2 = 0
        while (index2 < size):
            key = keyArray[index2]
            value = self.hashMap.get_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var index = 0
            while (index < J.s_length_0(replace)):
                newStringBuffer.delete_2(0, newStringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var begin = J.s_indexOf_2(replace, key, index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (begin != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    System.out.println_1(self.FOUND_KEY)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    var end = (J.s_indexOf_2(replace, 10, (((int(begin + J.s_length_0(key)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if (end >= 0):
                        newStringBuffer.append_1(J.s_substring_2(replace, 0, begin))
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        index = newStringBuffer.length_0()
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        newStringBuffer.append_1(J.s_substring_2(replace, end, J.s_length_0(replace)))
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        replace = J.d_toString_0(newStringBuffer)
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        totalNumberOfReplaces = J.jint(totalNumberOfReplaces + 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                else:
                    break
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index2 = J.jint(index2 + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().REPLACE):
        self.logUtil.putF_3((J.jstrs("Total Number Of Replaces: ") + J.jstr(totalNumberOfReplaces)), self, self.ALL)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return replace

static func main_1(args):
    while true:
        var stringUtil = StringUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var appUrlGlobals = AppUrlGlobals.new().jinit_AppUrlGlobals_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        appUrlGlobals.setWebappPath_1("G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")
        if JThrowable.any_pending and JThrowable.pending != null: break
        URLGLOBALS.init_1(appUrlGlobals)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var testString = "\"super gun\" big tank \"goodgunriflegun"
        var replace = Replace.new().jinit_Replace_2_String_String("gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz")
        if JThrowable.any_pending and JThrowable.pending != null: break
        System.out.println_1((J.jstrs("Old String: ") + J.jstrs(testString)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        testString = replace.all_1(testString)
        if JThrowable.any_pending and JThrowable.pending != null: break
        System.out.println_1((J.jstrs("New String: ") + J.jstrs(testString)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var replaceCat = Replace.new().jinit_Replace_2_String_String("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", stringUtil.EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        testString = replaceCat.all_1(testString)
        if JThrowable.any_pending and JThrowable.pending != null: break
        System.out.println_1((J.jstrs("New String: ") + J.jstrs(testString)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

