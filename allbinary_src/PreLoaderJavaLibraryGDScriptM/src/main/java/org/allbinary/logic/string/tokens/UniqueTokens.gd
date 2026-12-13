# Generated Code Do Not Modify
# package org.allbinary.logic.string.tokens
class_name UniqueTokens
extends JObject

const jinterfaces_UniqueTokens = " "
const jclassname_UniqueTokens = "org.allbinary.logic.string.tokens.UniqueTokens"
var specialCharacters = null

func jfields_UniqueTokens():
    self.specialCharacters = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_UniqueTokens_0():
    super.jinit_JObject_0()
    self.jfields_UniqueTokens()
    self.specialCharacters.add_1("!")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("@")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1(CommonPhoneStrings.getInstance_0().POUND)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("$")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("%")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("^")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1(CommonSeps.getInstance_0().AMPERSAND)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1(CommonPhoneStrings.getInstance_0().STAR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("(")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1(")")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("-")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("_")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("+")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("=")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("\\")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("|")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1(AbPathData.getInstance_0().EXTENSION_SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1(",")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("<")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1(">")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("?")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("/")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("~")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.specialCharacters.add_1("`")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getWhithoutDashesAndSkipNumberOnlyTokens_1(stringVector):
    while true:
        var hashSet = HashSet.new().jinit_HashSet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var index = 0
        var commonSeps = CommonSeps.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        while (index < stringVector.size_0()):
            var keywords = stringVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var tokenizer = Tokenizer.new().jinit_Tokenizer_1(commonSeps.COMMA)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var keywordVector = tokenizer.getTokensFromString_2(keywords, BasicArrayListD.new().jinit_BasicArrayListD_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var forIndex = 0
                while (forIndex < keywordVector.size_0()):
                    var cleanString = keywordVector.get_1(forIndex)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    cleanString = J.s_trim_0(cleanString)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(cleanString, 45) != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                        cleanString = Replace.new().jinit_Replace_2("-", commonSeps.SPACE).all_1(cleanString)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    hashSet.add_1(cleanString)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(cleanString, 32) != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                        var spaceTokenizer = Tokenizer.new().jinit_Tokenizer_1(commonSeps.SPACE)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        var subKeywordVector = spaceTokenizer.getTokensFromString_2(cleanString, BasicArrayListD.new().jinit_BasicArrayListD_0())
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if true:
                            var spaceIndex = 0
                            while (spaceIndex < subKeywordVector.size_0()):
                                var subCleanString = subKeywordVector.get_1(spaceIndex)
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                if ((not isSpecialCharacter_1(subCleanString)) and (not numberOnly_1(subCleanString))):
                                    hashSet.add_1(subCleanString)
                                    if JThrowable.any_pending and JThrowable.pending != null: break
                                if JThrowable.any_pending and JThrowable.pending != null: break
                                spaceIndex = J.jint(spaceIndex + 1)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    forIndex = J.jint(forIndex + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return hashSet
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func numberOnly_1(subCleaningString):
    while true:
        Integer.parseInt_1(subCleaningString)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "NumberFormatException")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isSpecialCharacter_1(subCleaningString):
    if true:
        var index = 0
        while (index < self.specialCharacters.size_0()):
            if (J.s_compareTo_1(subCleaningString, self.specialCharacters.get_1(index)) == 0):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

