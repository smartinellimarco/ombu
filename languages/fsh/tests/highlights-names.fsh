// Systems
^^^^^^^^^^ @comment.line
Alias: $SCT = http://snomed.info/sct
^^^^^ @keyword.storage.type
       ^^^^ @namespace
            ^ @operator
              ^^^^^^^^^^^^^^^^^^^^^^ @markup.link.url
Alias: Loinc = http://loinc.org|2.72
^^^^^ @keyword.storage.type
       ^^^^^ @namespace
             ^ @operator
               ^^^^^^^^^^^^^^^^ @markup.link.url
                                ^^^^ @constant.numeric

Profile:     LabReport
^^^^^^^ @keyword.storage.type
             ^^^^^^^^^ @type
Parent:      DiagnosticReport
^^^^^^ @keyword
             ^^^^^^^^^^^^^^^^ @type
Id:          lab-report
^^ @keyword
             ^^^^^^^^^^ @label
Title:       "Report"
^^^^^ @keyword
             ^^^^^^^^ @string
Description: """The *report*
^^^^^^^^^^^ @keyword
             ^^^^^^^ @string
                     ^^^^^^ @markup.italic
of "a" lab"""
^^^^^^^^^^^^^ @string
* insert Header(LabReport, 3)
  ^^^^^^ @keyword.control.import
         ^^^^^^ @function
                ^^^^^^^^^ @string
                           ^ @constant.numeric
* ^status = #draft
  ^^^^^^^ @attribute
          ^ @operator
            ^^^^^^ @constant
* ^context[+].type = #element
  ^^^^^^^^^^^^^^^^ @attribute
                   ^ @operator
                     ^^^^^^^^ @constant
* . ^short = "A report \"x\""
  ^ @variable.other.member
    ^^^^^^ @attribute
           ^ @operator
             ^^^^^^^^^^ @string
                       ^^ @constant.character.escape
                         ^ @string
                          ^^ @constant.character.escape
                            ^ @string
* code from LabCodes|1.0 (preferred)
  ^^^^ @variable.other.member
       ^^^^ @keyword
            ^^^^^^^^ @type
                     ^^^ @constant.numeric
                          ^^^^^^^^^ @constant.builtin
* status and subject MS ?!
  ^^^^^^ @variable.other.member
         ^^^ @keyword.operator
             ^^^^^^^ @variable.other.member
                     ^^ @keyword.storage.modifier
                        ^^ @keyword.storage.modifier
* result 1..* MS
  ^^^^^^ @variable.other.member
         ^^^^ @constant.numeric.integer
              ^^ @keyword.storage.modifier
* value[x] only Quantity or Reference(Patient or Group) or CodeableConcept
  ^^^^^^^^ @variable.other.member
           ^^^^ @keyword
                ^^^^^^^^ @type
                         ^^ @keyword.operator
                            ^^^^^^^^^ @type.builtin
                                      ^^^^^^^ @type
                                              ^^ @keyword.operator
                                                 ^^^^^ @type
                                                        ^^ @keyword.operator
                                                           ^^^^^^^^^^^^^^^ @type
* code obeys lab-1 and lab-2
  ^^^^ @variable.other.member
       ^^^^^ @keyword
             ^^^^^ @function
                   ^^^ @keyword.operator
                       ^^^^^ @function
* category contains
  ^^^^^^^^ @variable.other.member
           ^^^^^^^^ @keyword
    $ext named kind 0..1 MS and
    ^^^^ @type
         ^^^^^ @keyword
               ^^^^ @variable.other.member
                    ^^^^ @constant.numeric.integer
                         ^^ @keyword.storage.modifier
                            ^^^ @keyword.operator
    study 1..
    ^^^^^ @variable.other.member
          ^^^ @constant.numeric.integer
* code = $SCT#1234 "Blood" (exactly)
  ^^^^ @variable.other.member
       ^ @operator
         ^^^^ @namespace
             ^^^^^ @constant
                   ^^^^^^^ @string
                            ^^^^^^^ @keyword
  * coding[0].display = "x"
    ^^^^^^^^^^^^^^^^^ @variable.other.member
                      ^ @operator
                        ^^^ @string

Invariant: lab-1
^^^^^^^^^ @keyword.storage.type
           ^^^^^ @function
Expression: "code.exists()"
^^^^^^^^^^ @keyword
            ^^^^^^^^^^^^^^^ @string
Severity: #error
^^^^^^^^ @keyword
          ^^^^^^ @constant

Instance: Report1
^^^^^^^^ @keyword.storage.type
          ^^^^^^^ @variable
InstanceOf: LabReport
^^^^^^^^^^ @keyword
            ^^^^^^^^^ @type
Usage: #example
^^^^^ @keyword
       ^^^^^^^^ @constant
* issued = 2024-01-02T10:00:00Z
  ^^^^^^ @variable.other.member
         ^ @operator
           ^^^^^^^^^^^^^^^^^^^^ @constant.numeric
* valueQuantity = 5.4 'mg/dL'
  ^^^^^^^^^^^^^ @variable.other.member
                ^ @operator
                  ^^^ @constant.numeric.float
                      ^^^^^^^ @string.special
* valueRatio = 1 'mg' : 2 'mL'
  ^^^^^^^^^^ @variable.other.member
             ^ @operator
               ^ @constant.numeric.integer
                 ^^^^ @string.special
                        ^ @constant.numeric.integer
                          ^^^^ @string.special
* active = true
  ^^^^^^ @variable.other.member
         ^ @operator
           ^^^^ @constant.builtin.boolean
* count = 3
  ^^^^^ @variable.other.member
        ^ @operator
          ^ @constant.numeric.integer
* subject = Reference(Patient1) "Ann"
  ^^^^^^^ @variable.other.member
          ^ @operator
            ^^^^^^^^^ @type.builtin
                      ^^^^^^^^ @type
                                ^^^^^ @string

ValueSet: LabCodes
^^^^^^^^ @keyword.storage.type
          ^^^^^^^^ @type
* include codes from system $SCT|2024 and valueset Other where concept is-a #1234 "Blood" and display regex /a.*b/
  ^^^^^^^ @keyword
          ^^^^^ @keyword
                ^^^^ @keyword
                     ^^^^^^ @keyword
                            ^^^^ @type
                                 ^^^^ @constant.numeric
                                      ^^^ @keyword.operator
                                          ^^^^^^^^ @keyword
                                                   ^^^^^ @type
                                                         ^^^^^ @keyword
                                                               ^^^^^^^ @variable.other.member
                                                                       ^^^^ @keyword.operator
                                                                            ^^^^^ @constant
                                                                                  ^^^^^^^ @string
                                                                                          ^^^ @keyword.operator
                                                                                              ^^^^^^^ @variable.other.member
                                                                                                      ^^^^^ @keyword.operator
                                                                                                            ^^^^^^ @string.regexp
* exclude $SCT#99
  ^^^^^^^ @keyword
          ^^^^ @namespace
              ^^^ @constant

CodeSystem: Kinds
^^^^^^^^^^ @keyword.storage.type
            ^^^^^ @type
* #a "A" "The first"
  ^^ @constant
     ^^^ @string
         ^^^^^^^^^^^ @string
  * #"b c" "B"
    ^ @constant
     ^^^^^ @string
           ^^^ @string

Logical: Model
^^^^^^^ @keyword.storage.type
         ^^^^^ @type
Characteristics: #can-be-target, #has-range
^^^^^^^^^^^^^^^ @keyword
                 ^^^^^^^^^^^^^^ @constant
                                 ^^^^^^^^^^ @constant
* name 1..1 string "Name" "The name"
  ^^^^ @variable.other.member
       ^^^^ @constant.numeric.integer
            ^^^^^^ @type
                   ^^^^^^ @string
                          ^^^^^^^^^^ @string

Mapping: ToV2
^^^^^^^ @keyword.storage.type
         ^^^^ @label
Source: LabReport
^^^^^^ @keyword
        ^^^^^^^^^ @label
Target: "http://hl7.org/v2"
^^^^^^ @keyword
        ^^^^^^^^^^^^^^^^^^^ @string
* code -> "OBR-4" "note" #x
  ^^^^ @variable.other.member
       ^^ @operator
          ^^^^^^^ @string
                  ^^^^^^ @string
                         ^^ @constant

RuleSet: Header(name, count)
^^^^^^^ @keyword.storage.type
         ^^^^^^ @function
                ^^^^ @variable.parameter
                      ^^^^^ @variable.parameter
* ^title = "{name}"
  ^^^^^^ @attribute
         ^ @operator
           ^^^^^^^^ @string
/* the end */
^^^^^^^^^^^^^ @comment.block
