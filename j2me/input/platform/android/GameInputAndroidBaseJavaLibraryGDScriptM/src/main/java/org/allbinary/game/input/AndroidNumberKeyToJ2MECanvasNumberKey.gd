# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name AndroidNumberKeyToJ2MECanvasNumberKey
extends JObject

const jinterfaces_AndroidNumberKeyToJ2MECanvasNumberKey = " "
const jclassname_AndroidNumberKeyToJ2MECanvasNumberKey = "org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey"
static var androidtoJavaMicroEditionKeyMap = null
static func jget_androidtoJavaMicroEditionKeyMap():
    jclinit_AndroidNumberKeyToJ2MECanvasNumberKey()
    return androidtoJavaMicroEditionKeyMap
static func jset_androidtoJavaMicroEditionKeyMap(value):
    jclinit_AndroidNumberKeyToJ2MECanvasNumberKey()
    androidtoJavaMicroEditionKeyMap = value
    return value

static var jclinitstate_AndroidNumberKeyToJ2MECanvasNumberKey = false
static func jclinit_AndroidNumberKeyToJ2MECanvasNumberKey():
    if jclinitstate_AndroidNumberKeyToJ2MECanvasNumberKey:
        return
    jclinitstate_AndroidNumberKeyToJ2MECanvasNumberKey = true
    androidtoJavaMicroEditionKeyMap = J.jnewarray(17, 0)

func jfields_AndroidNumberKeyToJ2MECanvasNumberKey():
    return self

static func init_0():
    jclinit_AndroidNumberKeyToJ2MECanvasNumberKey()
    AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.jget_KEYCODE_0()] = Canvas.jget_KEY_NUM0()
    AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.jget_KEYCODE_1()] = Canvas.jget_KEY_NUM1()
    AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.jget_KEYCODE_2()] = Canvas.jget_KEY_NUM2()
    AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.jget_KEYCODE_3()] = Canvas.jget_KEY_NUM3()
    AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.jget_KEYCODE_4()] = Canvas.jget_KEY_NUM4()
    AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.jget_KEYCODE_5()] = Canvas.jget_KEY_NUM5()
    AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.jget_KEYCODE_6()] = Canvas.jget_KEY_NUM6()
    AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.jget_KEYCODE_7()] = Canvas.jget_KEY_NUM7()
    AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.jget_KEYCODE_8()] = Canvas.jget_KEY_NUM8()
    AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[KeyEvent.jget_KEYCODE_9()] = Canvas.jget_KEY_NUM9()

func jinit_AndroidNumberKeyToJ2MECanvasNumberKey_0():
    jclinit_AndroidNumberKeyToJ2MECanvasNumberKey()
    super.jinit_JObject_0()
    self.jfields_AndroidNumberKeyToJ2MECanvasNumberKey()
    pass
    return self

static func getKey_1(key):
    jclinit_AndroidNumberKeyToJ2MECanvasNumberKey()
    if (key < J.jlen(AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap)):
        var value = AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap[key]
        if (value != 0):
            return value
    return key

