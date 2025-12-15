// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Shopping List Contract
/// A shared object for managing shoppinglist.
/// Rules:
/// - anyone can create and share a shoppinglist
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module shoppinglist::contract {
  /// A shared shoppinglist object.
  public struct Shoppinglist has key {
    id: UID,
    owner: address,
    item_count: u64
  }

  /// Create and share a Shoppinglist object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Shoppinglist {
      id: object::new(ctx),
      owner: ctx.sender(),
      item_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_item(manager: &mut Shoppinglist, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.item_count = manager.item_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_item(manager: &mut Shoppinglist, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.item_count > 0, 1);
    manager.item_count = manager.item_count - 1;
  }

  /// Get count
  public fun get_item_count(manager: &Shoppinglist): u64 {
    manager.item_count
  }
}
