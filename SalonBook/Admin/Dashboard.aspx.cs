using System;
using System.Data;

namespace SalonBook.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // التحقق من تسجيل الدخول
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            // التحقق من الدور
            if (Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("~/Home.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            lblUserName.Text = Session["UserName"].ToString();

            // جلب الإحصائيات
            SalonDAL dal = new SalonDAL();
            DataRow stats = dal.GetAdminStats();

            if (stats == null) return;

            int customers = (int)stats["TotalCustomers"];
            int owners = (int)stats["TotalOwners"];
            int salons = (int)stats["TotalSalons"];
            int pendingSalons = (int)stats["PendingSalons"];
            int reservations = (int)stats["TotalReservations"];
            decimal revenue = (decimal)stats["TotalRevenue"];

            lblCustomers.Text = customers.ToString();
            lblOwners.Text = owners.ToString();
            lblSalons.Text = salons.ToString();
            lblReservations.Text = reservations.ToString();
            lblRevenue.Text = revenue.ToString("F0");
            lblTotalUsers.Text = (customers + owners).ToString();

            // عرض الصالونات بانتظار الموافقة
            if (pendingSalons > 0)
            {
                pnlPendingAlert.Visible = true;
                lblPendingCount.Text = pendingSalons.ToString();
                lblPendingExtra.Text = "+ " + pendingSalons + " بانتظار الموافقة";
                lblPendingBadge.Visible = true;
                lblPendingBadge.Text = pendingSalons.ToString();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }
    }
}