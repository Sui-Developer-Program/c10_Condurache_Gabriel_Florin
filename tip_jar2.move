// https://faucet.sui.io/

module tip_jar2::tip_jar2;
use sui::coin::Coin;
use sui::sui::SUI;

public struct TipJar2 has key{
    id : UID,
    no_of_tips: u64,
    total_amount: u64,
    owner: address,
}

fun init(ctx : &mut TxContext)
{
    let tip_jar2 = TipJar2{
        id:object :: new(ctx),
        no_of_tips:0,
        total_amount:0,
        owner: ctx.sender(),
    };
    sui::transfer::share_object(tip_jar2);
}

public fun tip(tip_jar2: &mut TipJar2, payment: Coin<SUI>)
{
    tip_jar2.no_of_tips = tip_jar2.no_of_tips + 1;
    tip_jar2.total_amount = tip_jar2.total_amount + payment.balance().value();

    sui::transfer::public_transfer(payment, tip_jar2.owner);
}
