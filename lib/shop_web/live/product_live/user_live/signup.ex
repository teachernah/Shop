defmodule ShopWeb.UserLive.Signup do
  use ShopWeb, :live_view

  def render(assigns) do
    ~H"""
      <div class="bg-[#FF6767]" style="background-image: url('/images/background.svg'); background-size: cover; background-position: center; height: 100vh; position: fixed; top: 0; left: 0; width: 100%; display: flex; justify-content: center; align-items: center;">
        <div class="grid grid-cols-2 gap-4 bg-white main-grid rounded-xl items-center justify-center text-center p-10 border-1 border-[#565454]">
          <div >
            <img src={~p"/images/R 2.svg"} width="433" class="R2Img" />
          </div>
          <div>
            <form action="/products" method="get" class="flex flex-col items-center space-y-6">
              <div class="text-4xl font-bold text-[#212427] ml-0 mr-auto">Sign up</div>
              <div class="grid grid-cols-6 w-full border border-[#565454] rounded-lg py-3 focus-within:ring-2 focus-within:ring-[#FF6767] focus-within:border-transparent">
                <img src={~p"/images/first-name.svg"} width="24" class="col-span-1 pt-2 justify-self-center" />
                <input type="text" name="first-name" placeholder="Enter your first name" required class="-ml-5 col-span-5 border-none focus:ring-0" />
              </div>
              <div class="grid grid-cols-6 w-full border border-[#565454] rounded-lg py-3 focus-within:ring-2 focus-within:ring-[#FF6767] focus-within:border-transparent">
                <img src={~p"/images/last-name.svg"} width="24" class="col-span-1 pt-2 justify-self-center" />
                <input type="text" name="last-name" placeholder="Enter your last name" required class="-ml-5 col-span-5 border-none focus:ring-0" />
              </div>
              <div class="grid grid-cols-6 w-full border border-[#565454] rounded-lg py-3 focus-within:ring-2 focus-within:ring-[#FF6767] focus-within:border-transparent">
                <img src={~p"/images/username.svg"} width="24" class="col-span-1 pt-2 justify-self-center" />
                <input type="text" name="username" placeholder="Enter username" required class="-ml-5 col-span-5 border-none focus:ring-0" />
              </div>
              <div class="grid grid-cols-6 w-full border border-[#565454] rounded-lg py-3 focus-within:ring-2 focus-within:ring-[#FF6767] focus-within:border-transparent">
                <img src={~p"/images/email.svg"} width="24" class="col-span-1 pt-2 justify-self-center" />
                <input type="email" name="email" placeholder="Enter your email" required class="-ml-5 col-span-5 border-none focus:ring-0" />
              </div>
              <div class="grid grid-cols-6 w-full border border-[#565454] rounded-lg py-3 focus-within:ring-2 focus-within:ring-[#FF6767] focus-within:border-transparent">
                <img src={~p"/images/password.svg"} width="24" class="col-span-1 pt-2 justify-self-center" />
                <input type="password" name="password" placeholder="Enter your password" required class="-ml-5 col-span-5 border-none focus:ring-0" />
              </div>
              <div class="grid grid-cols-6 w-full border border-[#565454] rounded-lg py-3 focus-within:ring-2 focus-within:ring-[#FF6767] focus-within:border-transparent">
                <img src={~p"/images/confirm-password.svg"} width="24" class="col-span-1 pt-2 justify-self-center" />
                <input type="password" name="password" placeholder="Confirm password" required class="-ml-5 col-span-5 border-none focus:ring-0" />
              </div>
              <div class="flex items-center ml-0 mr-auto space-x-2">
                <input type="checkbox" name="terms" required class="accent-[#FF6767]"/>
                <label for="terms" class="text-sm text-[#565454]">I agree to all terms</label>
              </div>
              <button type="submit" class="ml-0 mr-auto bg-[#FF9090] text-white py-3 px-6 rounded-md hover:bg-red-600 transition duration-300">
                Register
              </button>
            </form>
            <div class="ml-0 mr-auto py-3">
              Already have an account? <a class="text-blue-300" href="/users/login">Sign In</a>
            </div>
          </div>
        </div>
      </div>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end
end
