Item {
    property list<Item> xs: [
        Item {
            x: 1
        },
        Text {}
    ]
    onClicked: {
        if (a) {
            go(
                1,
                2
            );
        }
    }
    function go() {
        return 1;
    }
}
