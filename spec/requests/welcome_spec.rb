require 'rails_helper'

RSpec.describe "Welcomes", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/welcome/index"
      expect(response).to have_http_status(:success)
    end

    it "assigns welcome message and current time" do
      get "/welcome/index"
      expect(assigns(:message)).to eq("Welcome to our Rails application!")
      expect(assigns(:current_time)).to be_a(Time)
    end
  end

  describe "GET /show" do
    it "returns http success" do
      get "/welcome/show"
      expect(response).to have_http_status(:success)
    end

    it "assigns greeting for guest user" do
      get "/welcome/show"
      expect(assigns(:personalized_message)).to eq("Hello, Guest!")
      expect(assigns(:greeting)).to be_present
    end

    it "assigns personalized message for specific user" do
      get "/welcome/show", params: { id: "123" }
      expect(assigns(:personalized_message)).to eq("Hello, User 123!")
      expect(assigns(:user_id)).to eq("123")
    end

    context "time-based greetings" do
      it "returns morning greeting between 0-11" do
        allow(Time).to receive(:now).and_return(Time.new(2023, 1, 1, 9, 0, 0))
        get "/welcome/show"
        expect(assigns(:greeting)).to eq("Good morning!")
      end

      it "returns afternoon greeting between 12-17" do
        allow(Time).to receive(:now).and_return(Time.new(2023, 1, 1, 15, 0, 0))
        get "/welcome/show"
        expect(assigns(:greeting)).to eq("Good afternoon!")
      end

      it "returns evening greeting after 17" do
        allow(Time).to receive(:now).and_return(Time.new(2023, 1, 1, 20, 0, 0))
        get "/welcome/show"
        expect(assigns(:greeting)).to eq("Good evening!")
      end
    end
  end
end
