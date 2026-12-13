# Generated Code Do Not Modify
# package org.allbinary.animation
class_name SVGAsJSONSimpleLoader
extends JObject

const jinterfaces_SVGAsJSONSimpleLoader = " "
const jclassname_SVGAsJSONSimpleLoader = "org.allbinary.animation.SVGAsJSONSimpleLoader"
var graphicsStrings = null
var shapeTypeFactory = null
var KEY_SVG = "svg"
var KEY_X1 = "x1"
var KEY_Y1 = "y1"
var KEY_X2 = "x2"
var KEY_Y2 = "y2"
var KEY_CX = "cx"
var KEY_CY = "cy"
var KEY_R = "r"
var KEY_X = null
var KEY_Y = null
var ERROR_PARSE_SVG_JSON = "Unable to parse SVG JSON"
var ERROR_MISSING_KEY_PREFIX = "Missing key: "
var ERROR_INVALID_NUMBER_PREFIX = "Invalid number for key: "
var ERROR_EXPECTED_OBJECT_PREFIX = "Expected object for: "
var EMPTY_POINTS = null
var SHAPE_SEPARATOR = null
var CIRCLE_SEGMENTS = 16
static var instance = null
static func jget_instance():
    jclinit_SVGAsJSONSimpleLoader()
    return instance
static func jset_instance(value):
    jclinit_SVGAsJSONSimpleLoader()
    instance = value
    return value

static var jclinitstate_SVGAsJSONSimpleLoader = false
static func jclinit_SVGAsJSONSimpleLoader():
    if jclinitstate_SVGAsJSONSimpleLoader:
        return
    jclinitstate_SVGAsJSONSimpleLoader = true
    instance = SVGAsJSONSimpleLoader.new().jinit_SVGAsJSONSimpleLoader_0()

func jfields_SVGAsJSONSimpleLoader():
    self.graphicsStrings = GraphicsStrings.getInstance_0()
    self.shapeTypeFactory = ShapeTypeFactory.getInstance_0()
    self.KEY_X = PositionStrings.getInstance_0().X
    self.KEY_Y = PositionStrings.getInstance_0().Y
    self.EMPTY_POINTS = PrimitiveIntUtil.getTwoDimensionalArrayInstance_0()
    self.SHAPE_SEPARATOR = [1000, 1000]
    return self

func jinit_SVGAsJSONSimpleLoader_0():
    jclinit_SVGAsJSONSimpleLoader()
    super.jinit_JObject_0()
    self.jfields_SVGAsJSONSimpleLoader()
    return self

static func getInstance_0():
    jclinit_SVGAsJSONSimpleLoader()
    return SVGAsJSONSimpleLoader.instance

func load_1(svgAsJson):
    if (svgAsJson == null):
        return self.EMPTY_POINTS
    while true:
        var root = JSONObject.new().jinit_JSONObject_1_String(svgAsJson)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var svgValue = root.opt_1(self.KEY_SVG)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var svg = (root if (svgValue == null) else asObject_2(svgValue, self.KEY_SVG))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var pointVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var objectArray = svg.keysAsArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(objectArray)
        if true:
            var index = 0
            while (index < size):
                var key = objectArray[index]
                var value = svg.opt_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if J.d_equals_1(self.shapeTypeFactory.KEY_LINE, key):
                    addShapes_3(pointVector, value, self.shapeTypeFactory.LINE)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif self.shapeTypeFactory.equals_1(key):
                    addShapes_3(pointVector, value, self.shapeTypeFactory.CIRCLE)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.d_equals_1(self.shapeTypeFactory.KEY_RECT, key) or J.d_equals_1(self.shapeTypeFactory.KEY_RECTANGLE, key)):
                    addShapes_3(pointVector, value, self.shapeTypeFactory.RECTANGLE)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69650 = toPoints_1(pointVector)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69650
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "JSONException")):
        var e = JThrowable.take()
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_2(self.ERROR_PARSE_SVG_JSON, e))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addShapes_3(pointVector, value, shapeType):
    if J.jinstanceof(value, "JSONArray"):
        var array = value
        var size = array.length_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if true:
            var index = 0
            while (index < size):
                addShape_3(pointVector, array.opt_1(index), shapeType)
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        addShape_3(pointVector, value, shapeType)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addShape_3(pointVector, value, shapeType):
    var shape = asObject_2(value, shapeType.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(shapeType, self.shapeTypeFactory.LINE):
        addLine_2(pointVector, shape)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif J.jsame(shapeType, self.shapeTypeFactory.CIRCLE):
        addCircle_2(pointVector, shape)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        addRectangle_2(pointVector, shape)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addLine_2(pointVector, line):
    addPoint_3(pointVector, readInt_2(line, self.KEY_X1), readInt_2(line, self.KEY_Y1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    addPoint_3(pointVector, readInt_2(line, self.KEY_X2), readInt_2(line, self.KEY_Y2))
    if JThrowable.any_pending and JThrowable.pending != null: return
    addSeparator_1(pointVector)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addCircle_2(pointVector, circle):
    var cx = readInt_2(circle, self.KEY_CX)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var cy = readInt_2(circle, self.KEY_CY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var radius = readInt_2(circle, self.KEY_R)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index <= self.CIRCLE_SEGMENTS):
            var angle = ((((Math.PI_ * 2.0) * index)) / self.CIRCLE_SEGMENTS)
            var x = J.jd2i(Math.round_1((float(cx) + ((Math.cos_1(angle) * float(radius))))))
            if JThrowable.any_pending and JThrowable.pending != null: return
            var y = J.jd2i(Math.round_1((float(cy) + ((Math.sin_1(angle) * float(radius))))))
            if JThrowable.any_pending and JThrowable.pending != null: return
            addPoint_3(pointVector, x, y)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addSeparator_1(pointVector)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addRectangle_2(pointVector, rectangle):
    var x = readInt_3(rectangle, self.KEY_X, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y = readInt_3(rectangle, self.KEY_Y, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var width = readInt_2(rectangle, self.graphicsStrings.WIDTH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = readInt_2(rectangle, self.graphicsStrings.HEIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addPoint_3(pointVector, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addPoint_3(pointVector, (((int(x + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addPoint_3(pointVector, (((int(x + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    addPoint_3(pointVector, x, (((int(y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    addPoint_3(pointVector, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addSeparator_1(pointVector)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addPoint_3(pointVector, x, y):
    pointVector.add_1([x, y])
    if JThrowable.any_pending and JThrowable.pending != null: return

func addSeparator_1(pointVector):
    pointVector.add_1([self.SHAPE_SEPARATOR[0], self.SHAPE_SEPARATOR[1]])
    if JThrowable.any_pending and JThrowable.pending != null: return

func readInt_2(anyType, key):
    var value = anyType.get_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (value == null):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs(self.ERROR_MISSING_KEY_PREFIX) + J.jstrs(key))))
        return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return toInt_2(value, key)

func readInt_3(anyType, key, defaultValue):
    while true:
        if anyType.has_1(key):
            var value = anyType.get_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN72910 = toInt_2(value, key)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN72910
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        e.printStackTrace_0()
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return defaultValue

func toInt_2(value, key):
    if J.jinstanceof(value, "Number"):
        return J.jd2i(Math.round_1(J.d_doubleValue_0((value))))
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (value is String):
        return J.jd2i(Math.round_1(Double.parseDouble_1(value)))
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs(self.ERROR_INVALID_NUMBER_PREFIX) + J.jstrs(key))))
    return 0

func asObject_2(value, name):
    if J.jinstanceof(value, "JSONObject"):
        return value
    JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs(self.ERROR_EXPECTED_OBJECT_PREFIX) + J.jstrs(name))))
    return J.jnil()

func toPoints_1(pointVector):
    if (pointVector.size_0() == 0):
        return self.EMPTY_POINTS
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var points = J.jnewarray2(pointVector.size_0(), 2, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < pointVector.size_0()):
            var point = pointVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            points[index] = point
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return points

static func main_1(args):
    jclinit_SVGAsJSONSimpleLoader()
    var svgAsJson = (J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("{\"svg\": {\n") + J.jstrs("    \"rect\": {\n"))) + J.jstrs("        \"width\": 20,\n"))) + J.jstrs("        \"fill\": \"#008c00\",\n"))) + J.jstrs("        \"height\": 20\n"))) + J.jstrs("    },\n"))) + J.jstrs("    \"xmlns\": \"http://www.w3.org/2000/svg\",\n"))) + J.jstrs("    \"width\": 20,\n"))) + J.jstrs("    \"height\": 20\n"))) + J.jstrs("}}\n"))
    var points = SVGAsJSONSimpleLoader.getInstance_0().load_1(svgAsJson)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuilder = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(points)
    if true:
        var index = 0
        while (index < size):
            var size2 = J.jlen(points[index])
            if true:
                var index2 = 0
                while (index2 < size2):
                    stringBuilder.appendint_1(points[index][index2])
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuilder.append_1(CommonSeps.getInstance_0().COMMA)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    System.out.println_1(J.d_toString_0(stringBuilder))
    if JThrowable.any_pending and JThrowable.pending != null: return

