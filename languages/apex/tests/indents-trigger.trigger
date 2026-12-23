trigger A on Account (
    before insert,
    after update
) {
    for (Account b : Trigger.new) {
        b.Name = 'c';
    }
}
