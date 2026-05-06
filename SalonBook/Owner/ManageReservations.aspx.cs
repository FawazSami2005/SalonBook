using System;
using System.Data;
using System.Globalization;
using System.Web.UI.WebControls;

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

        // ========== الفلاتر ==========
        protected void btnAll_Click(object sender, EventArgs e) { SetActive("All"); }
        protected void btnConfirmed_Click(object sender, EventArgs e) { SetActive("Confirmed"); }
        protected void btnPending_Click(object sender, EventArgs e) { SetActive("Pending"); }
        protected void btnCancelled_Click(object sender, EventArgs e) { SetActive("Cancelled"); }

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

        // ========== الإجراءات (تأكيد / إلغاء) ==========
        protected void rptReservations_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            try
            {
                int resId = int.Parse(e.CommandArgument.ToString());
                ReservationDAL dal = new ReservationDAL();

                if (e.CommandName == "ConfirmOwner")
                {
                    if (dal.UpdateReservationStatus(resId, "Confirmed"))
                    {
                        lblSuccess.Text = "✓ تم تأكيد الحجز بنجاح";
                        lblSuccess.Visible = true;
                    }
                }
                else if (e.CommandName == "CancelOwner")
                {
                    if (dal.UpdateReservationStatus(resId, "Cancelled"))
                    {
                        lblSuccess.Text = "✓ تم إلغاء الحجز";
                        lblSuccess.Visible = true;
                    }
                }

                LoadData(hdnFilter.Value);
            }
            catch (Exception ex)
            {
                lblSuccess.Text = "خطأ: " + ex.Message;
                lblSuccess.Visible = true;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }

        // ========== Helpers ==========

        public string FormatDate(object date)
        {
            DateTime d = (DateTime)date;
            string[] days = { "أحد", "إثنين", "ثلاثاء", "أربعاء", "خميس", "جمعة", "سبت" };
            string[] months = { "يناير","فبراير","مارس","أبريل","مايو","يونيو",
                                "يوليو","أغسطس","سبتمبر","أكتوبر","نوفمبر","ديسمبر" };
            return string.Format("{0} {1} {2}",
                                days[(int)d.DayOfWeek],
                                d.Day,
                                months[d.Month - 1]);
        }

        public string FormatTime(object time)
        {
            TimeSpan t = (TimeSpan)time;
            DateTime dt = DateTime.Today.Add(t);
            return dt.ToString("h:mm tt", new CultureInfo("ar-SA"));
        }

        public string GetStatusClass(object status)
        {
            string s = status.ToString();
            switch (s)
            {
                case "Confirmed": return "badge badge-confirmed";
                case "Pending": return "badge badge-pending";
                case "Cancelled": return "badge badge-cancelled";
                default: return "badge";
            }
        }

        public string GetStatusText(object status)
        {
            string s = status.ToString();
            switch (s)
            {
                case "Confirmed": return "✓ مؤكد";
                case "Pending": return "⏳ قيد الانتظار";
                case "Cancelled": return "✕ ملغي";
                default: return s;
            }
        }
    }
}