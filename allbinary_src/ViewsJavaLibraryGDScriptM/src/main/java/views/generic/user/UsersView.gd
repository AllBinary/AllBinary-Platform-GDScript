# Generated Code Do Not Modify
# package views.generic.user
class_name UsersView
extends HttpStoreComponentView

const jinterfaces_UsersView = " DomNodeInterface "
const jclassname_UsersView = "views.generic.user.UsersView"
var logUtil = null
var userVector = null

func jfields_UsersView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_UsersView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_UsersView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    while true:
        var usersNode = document.createElement_1(UsersData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = self.userVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var userInterface = self.userVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (userInterface != null):
                    var node = UserDomNode.new().jinit_UserDomNode_1(userInterface).toXmlNode_1(document)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    usersNode.appendChild_1(node)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    self.logUtil.putF_3("UserHelper", self, "toXmlNode")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return usersNode
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68299 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68299
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

