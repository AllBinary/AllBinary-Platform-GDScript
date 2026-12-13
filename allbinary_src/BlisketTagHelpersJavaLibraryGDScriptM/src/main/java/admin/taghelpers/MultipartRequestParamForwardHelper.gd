# Generated Code Do Not Modify
# package admin.taghelpers
class_name MultipartRequestParamForwardHelper
extends JObject

const jinterfaces_MultipartRequestParamForwardHelper = " "
const jclassname_MultipartRequestParamForwardHelper = "admin.taghelpers.MultipartRequestParamForwardHelper"
var logUtil = null
var pageContext = null
var requestMapInterface = null
var page = null
var command = null
var paramVector = null

func jfields_MultipartRequestParamForwardHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_MultipartRequestParamForwardHelper_5(parentHelperTag, page, command, paramVector, pageContext):
    super.jinit_JObject_0()
    self.jfields_MultipartRequestParamForwardHelper()
    self.pageContext = pageContext
    self.page = page
    self.command = command
    self.paramVector = paramVector
    self.requestMapInterface = InventoryItemViewParentTagHelper.getInstance_0().getRequestMapInterface_1(parentHelperTag)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func forward_0():
    while true:
        if shouldForward_0():
            var params = getParams_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.page)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(params)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.pageContext.forward_1(J.d_toString_0(stringBuffer))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "forward()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getParams_0():
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var AMP = commonSeps.AMPERSAND
    var QUESTION = commonSeps.QUESTION
    var EQUALS = commonSeps.EQUALS
    var hashMap = self.requestMapInterface.getRequestHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.paramVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var key = self.paramVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var value = hashMap.get_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index != 0):
                stringBuffer.append_1(AMP)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                stringBuffer.append_1(QUESTION)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(EQUALS)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(value)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func shouldForward_0():
    var hashMap = self.requestMapInterface.getRequestHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var requestCommand = hashMap.get_1(GLOBALS2.ADMINCOMMAND)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (StringValidationUtil.getInstance_0().isEmpty_1(self.command) or (((not StringValidationUtil.getInstance_0().isEmpty_1(requestCommand)) and (J.s_compareTo_1(self.command, requestCommand) == 0)))):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

