using System;
using System.Data;
using System.Web.UI.WebControls;

namespace SalonBook.Admin
{
    public partial class ApproveSalons : System.Web.UI.Page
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
                LoadPendingSalons();
            }
        }

        private void LoadPendingSalons()
        {
            SalonDAL dal = new SalonDAL();
            DataTable dt = dal.GetPendingSalons();

            if (dt.Rows.Count > 0)
            {
                rptPending.DataSource = dt;
                rptPending.DataBind();
                pnlEmpty.Visible = false;
            }
            else
            {
                rptPending.Visible = false;
                pnlEmpty.Visible = true;
            }
        }

        protected void rptPending_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int salonId = int.Parse(e.CommandArgument.ToString());
            SalonDAL dal = new SalonDAL();

            if (e.CommandName == "Approve")
            {
                if (dal.ApproveSalon(salonId))
                {
                    ShowSuccess("✓ تمت الموافقة على الصالون بنجاح");
                    LoadPendingSalons();
                }
            }
            else if (e.CommandName == "Reject")
            {
                if (dal.RejectSalon(salonId))
                {
                    ShowSuccess("✓ تم رفض وحذف الصالون");
                    LoadPendingSalons();
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }

        private void ShowSuccess(string msg)
        {
            lblSuccess.Text = msg;
            lblSuccess.Visible = true;
        }
    }
}