# Create demo account
acc = Account.find_or_create_by!(name: "Demo Tenant", subdomain: "demo")

# Create demo user
user = User.find_or_create_by!(email: "admin@demo.local") do |u|
  u.password = "Password123!"
  u.password_confirmation = "Password123!"
  u.account = acc
end

# Create some sample service items
service1 = ServiceItem.find_or_create_by!(
  account: acc,
  kind: "consultation",
  name: "Business Consultation"
) do |s|
  s.base_price_cents = 15000 # $150.00
  s.metadata = { duration: "1 hour", expertise: "business strategy" }
end

service2 = ServiceItem.find_or_create_by!(
  account: acc,
  kind: "support",
  name: "Technical Support"
) do |s|
  s.base_price_cents = 5000 # $50.00
  s.metadata = { duration: "30 minutes", expertise: "technical" }
end

# Create basic price rules
PriceRule.find_or_create_by!(
  service_item: service1,
  formula: "base_price"
) do |pr|
  pr.conditions = { "time_of_day" => "business_hours" }
  pr.currency = "USD"
end

# Create a sample provider
Provider.find_or_create_by!(
  account: acc,
  provider_type: "whatsapp"
) do |p|
  p.credentials = {
    "access_token" => "YOUR_WHATSAPP_ACCESS_TOKEN",
    "phone_number_id" => "YOUR_PHONE_NUMBER_ID",
    "webhook_verify_token" => "YOUR_WEBHOOK_VERIFY_TOKEN"
  }
end

puts "Seeded: #{acc.name} / #{user.email} : Password123!"
puts "Created #{ServiceItem.count} service items"
puts "Created #{Provider.count} providers"