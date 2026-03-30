module anchor_stone::kings_chamber {
    use sui::object::{Self, UID};
    use sui::tx_context::{Self, TxContext};
    use sui::clock::{Self, Clock};
    use sui::transfer;

    // Define the Mushroom as an on-chain object
    public struct Mushroom has key {
        id: UID,
        planted_at: u64, // Timestamp in milliseconds
        is_ready: bool,
    }

    // The "Planting" function: Records the start time from the Sui Clock
    public entry fun plant_mushroom(clock: &Clock, ctx: &mut TxContext) {
        let now = clock::timestamp_ms(clock);
        let mushroom = Mushroom {
            id: object::new(ctx),
            planted_at: now,
            is_ready: false,
        };
        transfer::transfer(mushroom, tx_context::sender(ctx));
    }

    // The "Harvest" function: Checks if 24 hours (86,400,000 ms) have passed
    public entry fun harvest_graphene(mushroom: &mut Mushroom, clock: &Clock) {
        let now = clock::timestamp_ms(clock);
        let growth_time = 86400000; // 24 hours in milliseconds
        
        if (now >= mushroom.planted_at + growth_time) {
            mushroom.is_ready = true;
            // Logic to swap the Mushroom object for a Graphene Brick item goes here
        }
    }
}
