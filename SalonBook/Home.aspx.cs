using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


using System.Data;

namespace SalonBook
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // عرض القائمة حسب حالة تسجيل الدخول
                if (Session["UserID"] != null)
                {
                    pnlGuest.Visible = false;
                    pnlUser.Visible = true;
                    lblUserName.Text = Session["UserName"].ToString();
                }
                else
                {
                    pnlGuest.Visible = true;
                    pnlUser.Visible = false;
                }

                LoadSalons();
            }
        }

        private void LoadSalons()
        {
            SalonDAL dal = new SalonDAL();
            DataTable dt = dal.GetAllApprovedSalons();

            lblUserName.Text = dt.Rows.Count.ToString();

            if (dt.Rows.Count > 0)
            {
                rptSalons.DataSource = dt;
                rptSalons.DataBind();
                pnlEmpty.Visible = false;
            }
            else
            {
                rptSalons.Visible = false;
                pnlEmpty.Visible = true;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Home.aspx");
        }
        public string GetImageStyle(object imagePath)
        {
            string path = imagePath?.ToString() ?? "";
            if (string.IsNullOrEmpty(path))
                return "";
            return string.Format("background-image: url('{0}');", path);
        }
    }
}
