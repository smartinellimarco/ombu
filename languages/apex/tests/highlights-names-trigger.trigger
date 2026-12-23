trigger InvoiceTrigger on Invoice__c (before insert, after update) {
^^^^^^^ @keyword.storage.type
        ^^^^^^^^^^^^^^ @function
                       ^^ @keyword
                          ^^^^^^^^^^ @type
                                      ^^^^^^ @keyword
                                             ^^^^^^ @keyword
                                                     ^^^^^ @keyword
                                                           ^^^^^^ @keyword
    if (Trigger.isBefore) {
    ^^ @keyword.control.conditional
        ^^^^^^^ @type
                ^^^^^^^^ @variable.other.member
        InvoiceHandler.onBefore(Trigger.new);
        ^^^^^^^^^^^^^^ @type
                       ^^^^^^^^ @function.method
                                        ^^^ @variable.other.member
    }
}
