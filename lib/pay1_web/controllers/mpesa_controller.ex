defmodule Pay1Web.MpesaController do
  use Pay1Web, :controller

#   def callback(conn, %{"Body" => %{"stkCallback" => callback_data}}) do
#     result_code = callback_data["ResultCode"]
#     checkout_id = callback_data["CheckoutRequestID"]

#     case result_code do
#       0 ->
#         # Extract metadata (Amount, Receipt, Phone)
#         items = callback_data["CallbackMetadata"]["Item"]

#         # Helper to find specific values in the Safaricom list format
#         receipt = Enum.find(items, &(&1["Name"] == "MpesaReceiptNumber"))["Value"]
#         amount = Enum.find(items, &(&1["Name"] == "Amount"))["Value"]
#         status ="✅ Payment Successful! ID: #{checkout_id} | Receipt: #{receipt} | Amt: #{amount}"


#         Pay1.PubSub
#         |> Phoenix.PubSub.broadcast("payments:#{checkout_id}", {:payment_update, status})

#         IO.puts "✅ Payment Successful! ID: #{checkout_id} | Receipt: #{receipt} | Amt: #{amount}"
#         # TODO: Update your Database here (e.g., Order.complete_payment(checkout_id))

#       _ ->
#         reason = callback_data["ResultDesc"]
#         IO.puts "❌ Payment Failed: #{reason}"
#     end

#     # Safaricom expects a 200 OK JSON response to stop retrying
#     json(conn, %{ResultCode: 0, ResultDesc: "Accepted"})
#   end
# end
def callback(conn, %{"Body" => %{"stkCallback" => callback_data}}) do
  items = callback_data["CallbackMetadata"]["Item"] || []

  receipt = get_item_value(items, "MpesaReceiptNumber")
  amount  = get_item_value(items, "Amount")
  phone   = get_item_value(items, "PhoneNumber")


  status =
    if callback_data["ResultCode"] == 0,
      do: "success",
      else: "failed"

  %Pay1.Payments.Payment{}
  |> Pay1.Payments.Payment.changeset(%{
    checkout_request_id: callback_data["CheckoutRequestID"],
    merchant_request_id: callback_data["MerchantRequestID"],
    phone: phone,
    amount: amount,
    status: status,
    receipt: receipt,
    result_desc: callback_data["ResultDesc"]
  })
  |> Pay1.Repo.insert()

  Phoenix.PubSub.broadcast(
    Pay1.PubSub,
    "payments:#{callback_data["CheckoutRequestID"]}",
    {:payment_update, "#{status} | #{receipt}"}
  )

  json(conn, %{ResultCode: 0, ResultDesc: "Accepted"})
end

  defp get_item_value(items, name) do
    case Enum.find(items, fn item -> item["Name"] == name end) do
      nil -> nil
      item -> item["Value"]
    end
  end
end
