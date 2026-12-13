# Generated Code Do Not Modify
# package org.allbinary.business.category
class_name CategoryUtil
extends JObject

const jinterfaces_CategoryUtil = " "
const jclassname_CategoryUtil = "org.allbinary.business.category.CategoryUtil"

func jfields_CategoryUtil():
    return self

func jinit_CategoryUtil_0():
    super.jinit_JObject_0()
    self.jfields_CategoryUtil()
    pass
    return self

static func getPathLevel_1(categoryPath):
    var count = StringUtils.countMatches_2(J.d_toString_0(categoryPath), AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return count

static func getNameFromNode_1(node):
    var attributes = node.getAttributes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var attrNode = attributes.getNamedItem_1(CategoryData.getInstance_0().LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (attrNode != null):
        return attrNode.getValue_0()
    else:
        var labelNode = DomSearchHelper.getNodeNoThrow_2(CategoryData.getInstance_0().LABEL, node.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (labelNode != null):
            return DomNodeHelper.getTextNodeValue_1(labelNode)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return StringUtil.getInstance_0().EMPTY_STRING

