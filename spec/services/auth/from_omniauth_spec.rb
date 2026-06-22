require "rails_helper"

RSpec.describe Auth::FromOmniauth do
  def auth_hash(provider: "github", uid: "12345", email: "dev@example.com")
    OmniAuth::AuthHash.new(provider: provider, uid: uid, info: { email: email })
  end

  it "creates a new user from the auth hash on first login" do
    user = described_class.call(auth_hash)

    expect(user).to be_persisted
    expect(user.provider).to eq("github")
    expect(user.uid).to eq("12345")
    expect(user.email).to eq("dev@example.com")
  end

  it "returns the existing user on subsequent logins from the same provider" do
    existing = described_class.call(auth_hash)

    found = described_class.call(auth_hash)

    expect(found).to eq(existing)
  end

  it "treats the same uid from different providers as different users" do
    github_user = described_class.call(auth_hash(provider: "github"))
    google_user = described_class.call(auth_hash(provider: "google_oauth2"))

    expect(github_user).not_to eq(google_user)
  end
end
