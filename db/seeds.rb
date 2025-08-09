# Ensure at least one admin user exists in every environment.
# Idempotent: this will only create an admin if none exist.

if defined?(User)
  require "securerandom"

  if User.admin.none?
    admin_email = ENV.fetch("ADMIN_EMAIL", "admin@library.local")
    admin_password = ENV["ADMIN_PASSWORD"].presence || SecureRandom.base58(20)

    admin = User.new(
      email_address: admin_email,
      password: admin_password,
      password_confirmation: admin_password,
      role: "admin"
    )

    if admin.save
      puts "[seeds] Created default admin user: #{admin_email}"
      if ENV["ADMIN_PASSWORD"].blank?
        puts "[seeds] Generated password: #{admin_password}"
      end
    else
      warn "[seeds] Failed to create default admin: #{admin.errors.full_messages.join(", ")}"
    end
  else
    puts "[seeds] Admin user already present; skipping creation"
  end
end
