# Generated Code Do Not Modify
# package tags
class_name CommandTag
extends CustomTagSupport

const jinterfaces_CommandTag = " "
const jclassname_CommandTag = "tags.CommandTag"
var tagStrings = null
var command = null

func jfields_CommandTag():
    self.tagStrings = TagStrings.getInstance_0()
    return self

func jinit_CommandTag_0():
    super.jinit_CustomTagSupport_0()
    self.jfields_CommandTag()
    pass
    return self

func setCommand_1(command):
    self.command = command

func getCommand_0():
    return self.command

