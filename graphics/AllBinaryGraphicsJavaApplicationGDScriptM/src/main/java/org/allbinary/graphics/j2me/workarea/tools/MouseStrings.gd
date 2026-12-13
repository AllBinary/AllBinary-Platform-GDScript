# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
class_name MouseStrings
extends JObject

const jinterfaces_MouseStrings = " "
const jclassname_MouseStrings = "org.allbinary.graphics.j2me.workarea.tools.MouseStrings"
var MOUSE_PRESSED = "mousePressed"
var MOUSE_RELEASED = "mouseReleased"
var MOUSE_CLICKED = "mouseClicked"
var MOUSE_DRAGGED = "mouseDragged"
var MOUSE_MOVED = "mouseMoved"
var MOUSE_PRESSED_LABEL = null
var MOUSE_RELEASED_LABEL = null
var MOUSE_CLICKED_LABEL = null
var MOUSE_DRAGGED_LABEL = null
var MOUSE_MOVED_LABEL = null
static var instance = null
static func jget_instance():
    jclinit_MouseStrings()
    return instance
static func jset_instance(value):
    jclinit_MouseStrings()
    instance = value
    return value

static var jclinitstate_MouseStrings = false
static func jclinit_MouseStrings():
    if jclinitstate_MouseStrings:
        return
    jclinitstate_MouseStrings = true
    instance = MouseStrings.new().jinit_MouseStrings_0()

func jfields_MouseStrings():
    self.MOUSE_PRESSED_LABEL = (J.jstrs("MousePressed") + J.jstrs(CommonSeps.getInstance_0().COLON_SEP))
    self.MOUSE_RELEASED_LABEL = (J.jstrs("MouseReleased") + J.jstrs(CommonSeps.getInstance_0().COLON_SEP))
    self.MOUSE_CLICKED_LABEL = (J.jstrs("MouseClicked") + J.jstrs(CommonSeps.getInstance_0().COLON_SEP))
    self.MOUSE_DRAGGED_LABEL = (J.jstrs("MouseDragged") + J.jstrs(CommonSeps.getInstance_0().COLON_SEP))
    self.MOUSE_MOVED_LABEL = (J.jstrs("MouseMoved") + J.jstrs(CommonSeps.getInstance_0().COLON_SEP))
    return self

func jinit_MouseStrings_0():
    jclinit_MouseStrings()
    super.jinit_JObject_0()
    self.jfields_MouseStrings()
    return self

static func getInstance_0():
    jclinit_MouseStrings()
    return MouseStrings.instance

