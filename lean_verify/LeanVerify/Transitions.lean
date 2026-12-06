import LeanVerify.State
namespace LeanVerify
def saccopharynx_gulper_bufferMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * saccopharynx_gulper_bufferUnitCostWei then none
  else if st.totalSupply + amount > saccopharynx_gulper_bufferMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def saccopharynx_gulper_bufferAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
