defmodule Pay1Web.CatalogLive.Show do
  use Pay1Web, :live_view

  alias Pay1.Context
  alias Pay1.StkPush

def mount(%{"id" => id}, _session, socket) do
  if connected?(socket) do
    Phoenix.PubSub.subscribe(Pay1.PubSub, "payments:#{id}")
  end

  {:ok,
   socket
   |> assign(:page_title, "Show Catalog")
   |> assign(:catalog, Context.get_catalog!(id))
   |> assign(:loading, false)
   |> assign(:payment_status, nil)}
end



def handle_event("pay", %{"id" => id}, socket) do
  catalog = Context.get_catalog!(id)

  phone = catalog.phone

  amount =
    case catalog.price do
      p when is_binary(p) -> String.to_integer(p)
      p -> p
    end

  case StkPush.send_request(phone, amount, catalog.id) do
    {:ok, response} ->
      body = Jason.decode!(response.body)
      checkout_id = body["CheckoutRequestID"]

      # Subscribe to THIS payment
      Phoenix.PubSub.subscribe(Pay1.PubSub, "payments:#{checkout_id}")

      # Save pending payment
      %Pay1.Payments.Payment{}
      |> Pay1.Payments.Payment.changeset(%{
        checkout_request_id: checkout_id,
        phone: phone,
        amount: amount,
        status: "pending",
        catalog_id: catalog.id
      })
      |> Pay1.Repo.insert()

      {:noreply,
       socket
       |> assign(:loading, true)
       |> assign(:payment_status, "⏳ Waiting for payment confirmation...")}

    {:error, reason} ->
      {:noreply,
       socket
       |> assign(:loading, false)
       |> assign(:payment_status, "❌ Failed to initiate payment")}
  end
end

def handle_info({:payment_update, status}, socket) do
  {:noreply,
   socket
   |> assign(:loading, false)
   |> assign(:payment_status, status)}
end









#   @impl true
#   def mount(%{"id" => id}, _session, socket) do
#     {:ok,
#      socket
#      |> assign(:page_title, "Show Catalog")
#      |> assign(:catalog, Context.get_catalog!(id))}
#   end

# #  @impl true
# #  def handle_event("pay", %{"id" => id}, socket) do
# #     catalog = Context.get_catalog!(id)


# #     number = catalog.phone
# #     id = catalog.id
# #     price = String.to_integer(catalog.price)

# #     case StkPush.send_request(number, price, id) do
# #       {:ok, response} ->
# #         IO.puts "STK Push initiated successfully: #{inspect(response)}"
# #         {:noreply, put_flash(socket, :info, "STK Push sent to #{number}!")}

# #       {:error, reason} ->
# #         IO.puts "Failed to initiate STK Push: #{inspect(reason)}"
# #         {:noreply, put_flash(socket, :error, "Payment failed: #{inspect(reason)}")}
# #     end
# #   end

# def handle_event("pay", %{"id" => id}, socket) do
#   catalog = Context.get_catalog!(id)

#   phone = catalog.phone
#   amount = String.to_integer(catalog.price)

#   case StkPush.send_request(phone, amount, catalog.id) do
#     {:ok, response} ->
#       body = Jason.decode!(response.body)

#       checkout_id = body["CheckoutRequestID"]
#       merchant_id = body["MerchantRequestID"]


#       %Pay1.Payments.Payment{}
#       |> Pay1.Payments.Payment.changeset(%{
#         checkout_request_id: checkout_id,
#         merchant_request_id: merchant_id,
#         phone: phone,
#         amount: amount,
#         status: "pending",
#         catalog_id: catalog.id
#       })
#       |> Pay1.Repo.insert()

#       IO.puts "STK Push initiated: #{checkout_id}"

#       {:noreply,
#        socket
#        |> put_flash(:info, "STK Push sent! Waiting for confirmation...")}

#     {:error, reason} ->
#       IO.puts "Failed to initiate STK Push: #{inspect(reason)}"

#       {:noreply,
#        put_flash(socket, :error, "Payment failed: #{inspect(reason)}")}
#   end
# end
# end
end
