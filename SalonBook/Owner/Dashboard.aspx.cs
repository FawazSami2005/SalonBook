using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


using System.Data;



namespace SalonBook.Owner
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
            if (Session["UserRole"].ToString() != "Owner")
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
            int ownerId = (int)Session["UserID"];

            // عرض اسم المستخدم
            lblUserName.Text = Session["UserName"].ToString();

            // جلب SalonID
            UserDAL userDal = new UserDAL();
            int salonId = userDal.GetSalonIdByOwner(ownerId);

            if (salonId == 0)
            {
                // لا يوجد صالون لهذا المستخدم
                lblSalonName.Text = "لا يوجد صالون مسجّل";
                lblSalonLoc.Text = "—";
                lblSalonDesc.Text = "يرجى التواصل مع الإدارة";
                return;
            }

            // جلب بيانات الصالون
            SalonDAL salonDal = new SalonDAL();
            DataRow salon = salonDal.GetSalonById(salonId);

            if (salon != null)
            {
                lblSalonName.Text = salon["SalonName"].ToString();
                lblSalonLoc.Text = salon["Location"].ToString();
                lblSalonDesc.Text = salon["Description"].ToString();

                bool isApproved = (bool)salon["IsApproved"];
                if (isApproved)
                {
                    lblApproval.Text = "✓ موافق عليه";
                    lblApproval.CssClass = "approval-badge approved";
                }
                else
                {
                    lblApproval.Text = "⏳ بانتظار الموافقة";
                    lblApproval.CssClass = "approval-badge pending";
                }
            }

            // جلب الإحصائيات
            DataRow stats = salonDal.GetSalonById(salonId);
            if (stats != null)
            {
                lblTotalBookings.Text = stats["TotalBookings"].ToString();
                lblConfirmed.Text = stats["Confirmed"].ToString();
                lblPending.Text = stats["Pending"].ToString();
                lblRevenue.Text = stats["Revenue"].ToString();
                lblServicesCount.Text = stats["ServicesCount"].ToString();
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