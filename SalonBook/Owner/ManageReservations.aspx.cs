using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;


namespace SalonBook.Owner
{
    public partial class ManageReservations : System.Web.UI.Page
    {
        private int salonId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (Session["UserRole"].ToString() != "Owner")
            {
                Response.Redirect("~/Home.aspx");
                return;
            }

            int ownerId = (int)Session["UserID"];
            UserDAL userDal = new UserDAL();
            salonId = userDal.GetSalonIdByOwner(ownerId);

            if (salonId == 0)
            {
                pnlEmpty.Visible = true;
                rptReservations.Visible = false;
                return;
            }

            if (!IsPostBack)
            {
                LoadData("All");
            }
        }

        private void LoadData(string filter)
        {
            ReservationDAL dal = new ReservationDAL();
            DataTable dt = dal.GetReservationsBySalon(salonId);

            if (filter != "All" && dt.Rows.Count > 0)
            {
                DataView dv = dt.DefaultView;
                dv.RowFilter = "Status = '" + filter + "'";
                dt = dv.ToTable();
            }

            if (dt.Rows.Count > 0)
            {
                rptReservations.DataSource = dt;
                rptReservations.DataBind();
                pnlEmpty.Visible = false;
                rptReservations.Visible = true;
            }
            else
            {
                rptReservations.Visible = false;
                pnlEmpty.Visible = true;
            }

            hdnFilter.Value = filter;
        }

        protected void btnAll_Click(object sender, EventArgs e)
        {
            SetActive("All");
        }

        protected void btnConfirmed_Click(object sender, EventArgs e)
        {
            SetActive("Confirmed");
        }

        protected void btnPending_Click(object sender, EventArgs e)
        {
            SetActive("Pending");
        }

        protected void btnCancelled_Click(object sender, EventArgs e)
        {
            SetActive("Cancelled");
        }

        private void SetActive(string filter)
        {
            btnAll.CssClass = "filter-btn";
            btnConfirmed.CssClass = "filter-btn";
            btnPending.CssClass = "filter-btn";
            btnCancelled.CssClass = "filter-btn";

            switch (filter)
            {
                case "All": btnAll.CssClass = "filter-btn active"; break;
                case "Confirmed": btnConfirmed.CssClass = "filter-btn active"; break;
                case "Pending": btnPending.CssClass = "filter-btn active"; break;
                case "Cancelled": btnCancelled.CssClass = "filter-btn active"; break;
            }

            LoadData(filter);
        }

        protected void rptReservations_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int resId = int.Parse(e.CommandArgument.ToString());
            ReservationDAL dal = new ReservationDAL();

            if (e.CommandName == "Confirm")
            {
                dal.UpdateReservationStatus(resId, "Confirmed");
                lblSuccess.Text = "تم تأكيد الحجز";
                lblSuccess.Visible = true;
            }
            else if (e.CommandName == "Cancel")
            {
                dal.UpdateReservationStatus(resId, "Cancelled");
                lblSuccess.Text = "تم إلغاء الحجز";
                lblSuccess.Visible = true;
            }

            LoadData(hdnFilter.Value);
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }

        public string GetBadgeClass(string status)
        {
            if (status == "Confirmed") return "badge badge-confirmed";
            if (status == "Pending") return "badge badge-pending";
            if (status == "Cancelled") return "badge badge-cancelled";
            return "badge";
        }

        public string GetBadgeText(string status)
        {
            if (status == "Confirmed") return "مؤكد";
            if (status == "Pending") return "قيد الانتظار";
            if (status == "Cancelled") return "ملغي";
            return status;
        }
    }
}