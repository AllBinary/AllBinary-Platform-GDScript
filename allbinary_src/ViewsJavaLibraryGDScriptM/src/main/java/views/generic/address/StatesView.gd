# Generated Code Do Not Modify
# package views.generic.address
class_name StatesView
extends JObject

const jinterfaces_StatesView = " DomNodeInterface "
const jclassname_StatesView = "views.generic.address.StatesView"
var logUtil = null
var commonStrings = null

func jfields_StatesView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_StatesView_0():
    super.jinit_JObject_0()
    self.jfields_StatesView()
    pass
    return self

func toXmlNode_1(document):
    while true:
        var node = document.createElement_1(StreetAddressData.STATES)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var statesFile = (J.jstrs((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(FREEBLISKET_PATH_GLOBALS.getInstance_0().LINEDATAPATH))) + J.jstrs("states.txt"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var lineReader = LineReader.new().jinit_LineReader_1(statesFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while lineReader.hasNext_0():
            var option = lineReader.next_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, StreetAddressData.STATE, option))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return node
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

