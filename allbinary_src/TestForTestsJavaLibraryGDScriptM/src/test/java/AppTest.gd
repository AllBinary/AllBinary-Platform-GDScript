# Generated Code Do Not Modify
class_name AppTest
extends JObject

const jinterfaces_AppTest = " "
const jclassname_AppTest = "AppTest"

func jfields_AppTest():
    return self

func jinit_AppTest_0():
    super.jinit_JObject_0()
    self.jfields_AppTest()
    return self

func testAddition_0():
    Assertions.assertEquals_2(2, (((int(1 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func testStringEquality_0():
    var expected = "Hello World!"
    var actual = "Hello World!"
    Assertions.assertEquals_2(expected, actual)
    if JThrowable.any_pending and JThrowable.pending != null: return

func testBooleanAssertions_0():
    Assertions.assertTrue_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    Assertions.assertFalse_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

