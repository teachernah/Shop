defmodule ShopWeb.UserLive.Login do
  use ShopWeb, :live_view

  def render(assigns) do
    ~H"""
      <div class="bg-[#FF6767]" style="background-image: url('/images/background.svg'); background-size: cover; background-position: center; height: 100vh; position: fixed; top: 0; left: 0; width: 100%; display: flex; justify-content: center; align-items: center;">
        <div class="grid grid-cols-2 gap-4 bg-white main-grid rounded-xl items-center justify-center text-center p-10 border-1 border-[#565454]">

          <div>
            <form action="/products" method="get" class="flex flex-col items-center space-y-6">
              <div class="text-4xl font-bold text-[#212427] ml-0 mr-auto">Sign in</div>
              <div class="grid grid-cols-6 w-full border border-[#565454] rounded-lg py-3 focus-within:ring-2 focus-within:ring-[#FF6767] focus-within:border-transparent">
                <img src={~p"/images/username.svg"} width="24" class="col-span-1 pt-2 justify-self-center" />
                <input type="text" name="username" placeholder="Enter username" required class="-ml-5 col-span-5 border-none focus:ring-0" />
              </div>
              <div class="grid grid-cols-6 w-full border border-[#565454] rounded-lg py-3 focus-within:ring-2 focus-within:ring-[#FF6767] focus-within:border-transparent">
                <img src={~p"/images/password.svg"} width="24" class="col-span-1 pt-2 justify-self-center" />
                <input type="password" name="password" placeholder="Enter your password" required class="-ml-5 col-span-5 border-none focus:ring-0" />
              </div>
              <div class="flex items-center ml-0 mr-auto space-x-2">
                <input type="checkbox" name="terms" required class="accent-[#FF6767]"/>
                <label for="terms" class="text-sm text-[#565454]">Remeber me</label>
              </div>
              <button type="submit" class="ml-0 mr-auto bg-[#FF9090] text-white py-3 px-6 rounded-md hover:bg-red-600 transition duration-300">
              Login
              </button>
            </form>
            <div class="flex flex-row py-3">
              <spanp>Or, Login with </spanp>
              <img src={~p"/images/facebook.svg"} width="24" class="ml-2"/>
              <img src={~p"/images/google.svg"} width="24" class="ml-2"/>
              <img src={~p"/images/twitter.svg"} width="24" class="ml-2"/>
            </div>
            <div class="ml-0 mr-auto py-3">
              Don't have an account? <a class="text-blue-300" href="/register">Create one</a>
            </div>
          </div>
          <div >
            <img src={~p"/images/R 3.svg"} width="433" class="R3Img" />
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
