use starknet::ContractAddress;

/// Interface that all treasury modules must implement.
///
/// A treasury module holds a DAO's funds. Funds only move when the module's
/// authorised governance module asks it to, so any governance module that
/// targets this interface can execute fund transfers on any compliant
/// treasury module, regardless of how either one is implemented.
#[starknet::interface]
pub trait ITreasuryModule<TContractState> {
    /// Transfers `amount` of an ERC20 token from the treasury to `recipient`.
    ///
    /// # Arguments
    /// * `token_address` - Address of the ERC20 token contract to transfer
    /// * `recipient` - Address that receives the tokens
    /// * `amount` - Amount to transfer, in the token's smallest unit
    ///
    /// # Requirements
    /// * Callable only by the current governance module (typically when
    ///   executing a passed proposal)
    /// * `recipient` must not be the zero address
    /// * `amount` must be greater than zero and not exceed the treasury's
    ///   balance of `token_address`
    fn execute_transfer(
        ref self: TContractState,
        token_address: ContractAddress,
        recipient: ContractAddress,
        amount: u256,
    );

    /// Sets the governance module authorised to execute transfers.
    ///
    /// # Arguments
    /// * `new_governance_module` - Address of the new governance module
    ///
    /// # Requirements
    /// * Callable only by an authorised account (the admin or the current
    ///   governance module, depending on the implementation)
    /// * `new_governance_module` must not be the zero address
    ///
    /// # Security
    /// The governance module controls every transfer out of the treasury, so
    /// changing it should follow the DAO's governance procedures.
    fn set_governance_module(ref self: TContractState, new_governance_module: ContractAddress);

    /// Returns the treasury's balance of an ERC20 token.
    ///
    /// # Arguments
    /// * `token_address` - Address of the ERC20 token contract
    ///
    /// # Returns
    /// The amount of `token_address` held by the treasury
    fn get_balance(self: @TContractState, token_address: ContractAddress) -> u256;
}
