module guestbook::guestbook;

use std::string::String;

public struct Message has store {
    author: address,
    content: String,
}

public struct Guestbook has key {
    id: UID,
    no_of_message: u64,
    messages: vector<Message>,
}

fun init(ctx: &mut TxContext) {
    let guestbook = Guestbook {
        id: object::new(ctx),
        no_of_message: 0,
        messages: vector::empty<Message>(),
    };

    sui::transfer::share_object(guestbook);
}

public fun add_message(guestbook: &mut Guestbook, message: Message) {
    guestbook.no_of_message = guestbook.no_of_message + 1;
    guestbook.messages.push_back(message);
}

public fun create_message(content: String, ctx: &mut TxContext): Message {
    Message {
        content,
        author: ctx.sender(),
    }
}