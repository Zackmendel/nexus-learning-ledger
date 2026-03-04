module nexus::learning_ledger {
    use std::string::{String, utf8};
    use sui::object::{Self, UID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};
    use sui::clock::{Self, Clock};
    use sui::event;

    public struct LearningEntry has key {
        id: UID,
        title: String,
        content_id: String,
        walrus_blob_id: String,
        extracted_at: u64,
        agent: address,
        category: String,
    }

    public struct LearningRegistry has key {
        id: UID,
        agent: address,
        total_entries: u64,
        owner: address,
    }

    public struct RegistryCap has key {
        id: UID,
        registry: address,
    }

    public struct LearningRecorded has copy, drop {
        entry_id: address,
        title: String,
        walrus_blob_id: String,
        agent: address,
    }

    public fun create_registry(
        owner: address,
        ctx: &mut TxContext
    ): (LearningRegistry, RegistryCap) {
        let agent = tx_context::sender(ctx);
        
        let registry = LearningRegistry {
            id: object::new(ctx),
            agent,
            total_entries: 0,
            owner,
        };
        
        let cap = RegistryCap {
            id: object::new(ctx),
            registry: object::uid_to_address(&registry.id),
        };
        
        (registry, cap)
    }

    public entry fun init_registry(
        ctx: &mut TxContext
    ) {
        let (registry, cap) = create_registry(tx_context::sender(ctx), ctx);
        transfer::transfer(registry, tx_context::sender(ctx));
        transfer::transfer(cap, tx_context::sender(ctx));
    }

    public entry fun record_learning(
        registry: &mut LearningRegistry,
        _cap: &RegistryCap,
        title: vector<u8>,
        content_id: vector<u8>,
        walrus_blob_id: vector<u8>,
        category: vector<u8>,
        clock: &Clock,
        ctx: &mut TxContext
    ) {
        let entry = LearningEntry {
            id: object::new(ctx),
            title: utf8(title),
            content_id: utf8(content_id),
            walrus_blob_id: utf8(walrus_blob_id),
            extracted_at: clock::timestamp_ms(clock),
            agent: registry.agent,
            category: utf8(category),
        };

        let entry_addr = object::uid_to_address(&entry.id);
        
        event::emit(LearningRecorded {
            entry_id: entry_addr,
            title: utf8(title),
            walrus_blob_id: utf8(walrus_blob_id),
            agent: registry.agent,
        });

        registry.total_entries = registry.total_entries + 1;
        transfer::transfer(entry, registry.owner);
    }

    public fun get_entry_info(entry: &LearningEntry): (
        String, String, String, u64, address
    ) {
        (entry.title, entry.content_id, entry.walrus_blob_id, 
         entry.extracted_at, entry.agent)
    }

    public fun get_registry_stats(registry: &LearningRegistry): (u64, address) {
        (registry.total_entries, registry.agent)
    }
}
