<?php
function g() {
    switch ($a) {
        case 1:
            b();
            c();
            break;
        case 2:
            d();
            return;
        default:
            e();
            f();
    }
}
