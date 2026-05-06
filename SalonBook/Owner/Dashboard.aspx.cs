using System;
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
            lblUserName.Text = Session["UserName"].ToString();

            // جلب SalonID
            UserDAL userDal = new UserDAL();
            int salonId = userDal.GetSalonIdByOwner(ownerId);

            if (salonId == 0)
            {
                lblSalonName.Text = "لا يوجد صالون مسجّل";
                lblSalonLoc.Text = "—";
                lblSalonDesc.Text = "يرجى التواصل مع الإدارة";
                btnDeleteSalon.Visible = false;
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
        }

        // ⭐ حذف الصالون مع كل البيانات + حذف حساب Owner
        protected void btnDeleteSalon_Click(object sender, EventArgs e)
        {
            try
            {
                int ownerId = (int)Session["UserID"];

                // جلب SalonID
                UserDAL userDal = new UserDAL();
                int salonId = userDal.GetSalonIdByOwner(ownerId);

                if (salonId == 0)
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                SalonDAL salonDal = new SalonDAL();

                // ١. حذف الصالون مع كل البيانات المرتبطة
                bool deleted = salonDal.DeleteSalonWithAllData(salonId);

                if (deleted)
                {
                    // ٢. حذف حساب المستخدم
                    salonDal.DeleteUser(ownerId);

                    // ٣. تنظيف Session
                    Session.Clear();
                    Session.Abandon();

                    // ٤. التوجيه للصفحة الرئيسية
                    Response.Redirect("~/Home.aspx");
                }
                else
                {
                    lblSalonName.Text = "حدث خطأ في الحذف، حاول مرة أخرى";
                }
            }
            catch (Exception ex)
            {
                lblSalonName.Text = "خطأ: " + ex.Message;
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