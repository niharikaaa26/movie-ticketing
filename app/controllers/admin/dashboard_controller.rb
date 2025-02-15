module Admin
class DashboardController <  Admin::BaseController
  before_action :authenticate_admin!
  # def index
  #   render template: "admin/index"
  #   @movies = Movie.all
  #   @users = User.all
  #   @shows = Show.all
  #   @tickets = Ticket.all
  # end
  def index
    @admin = Admin.all # Fetch all admin records
  end

end
end
