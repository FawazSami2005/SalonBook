using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace SalonBook
{
    public partial class Services : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // عرض حالة تسجيل الدخول
                if (Session["UserID"] != null)
                {
                    pnlGuest.Visible = false;
                    pnlUser.Visible = true;
                    lblUserName.Text = Session["UserName"].ToString();
                }

                // قراءة SalonID من الرابط (URL)
                string idParam = Request.QueryString["id"];
                if (string.IsNullOrEmpty(idParam))
                {
                    Response.Redirect("Home.aspx");
                    return;
                }

                int salonId;
                if (!int.TryParse(idParam, out salonId))
                {
                    Response.Redirect("Home.aspx");
                    return;
                }

                LoadSalonInfo(salonId);
                LoadServices(salonId);
            }
        }

        private void LoadSalonInfo(int salonId)
        {
            SalonDAL dal = new SalonDAL();
            DataRow salon = dal.GetSalonById(salonId);

            if (salon == null)
            {
                Response.Redirect("Home.aspx");
                return;
            }

            lblSalonName.Text = salon["SalonName"].ToString();
            lblSalonLocation.Text = salon["Location"].ToString();
            lblSalonRating.Text = salon["Rating"].ToString();

            string imgPath = salon["ImagePath"].ToString();
            imgSalon.ImageUrl = string.IsNullOrEmpty(imgPath) ? "images/salon1.jpg" : imgPath;
        }

        private void LoadServices(int salonId)
        {
            ServiceDAL dal = new ServiceDAL();
            DataTable dt = dal.GetServicesBySalon(salonId);

            // إضافة عمود SalonID لاستخدامه في رابط الحجز
            if (!dt.Columns.Contains("SalonID"))
                dt.Columns.Add("SalonID", typeof(int));

            foreach (DataRow row in dt.Rows)
                row["SalonID"] = salonId;

            if (dt.Rows.Count > 0)
            {
                rptServices.DataSource = dt;
                rptServices.DataBind();
                pnlEmpty.Visible = false;
            }
            else
            {
                rptServices.Visible = false;
                pnlEmpty.Visible = true;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Home.aspx");
        }
    }
}
