using System;
using System.Data;
using System.Globalization;
using System.Web.UI.WebControls;

namespace SalonBook
{
    public partial class Reservation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // التحقق من تسجيل الدخول
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            lblUserName.Text = Session["UserName"].ToString();

            // عرض رسالة النجاح لو جاء من Payment
            if (!IsPostBack && Request.QueryString["success"] == "1")
                pnlSuccess.Visible = true;

            if (!IsPostBack)
            {
                LoadReservations();
            }
        }

        private void LoadReservations()
        {
            int userId = (int)Session["UserID"];
            ReservationDAL dal = new ReservationDAL();
            DataTable dt = dal.GetReservationsByUser(userId);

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
        }

        protected void rptReservations_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "CancelRes")
            {
                try
                {
                    int reservationId = int.Parse(e.CommandArgument.ToString());

                    ReservationDAL dal = new ReservationDAL();
                    bool ok = dal.CancelReservation(reservationId);

                    if (ok)
                    {
                        // إخفاء رسالة النجاح من الحجز السابق
                        pnlSuccess.Visible = false;

                        // إظهار رسالة الإلغاء
                        lblCancelMsg.Text = "✓ تم إلغاء الحجز بنجاح";
                        lblCancelMsg.Visible = true;

                        // إعادة تحميل القائمة
                        LoadReservations();
                    }
                    else
                    {
                        lblCancelMsg.Text = "لم يتم الإلغاء، حاول مرة أخرى";
                        lblCancelMsg.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    lblCancelMsg.Text = "خطأ: " + ex.Message;
                    lblCancelMsg.Visible = true;
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }

        // ========== Helpers ==========

        public string FormatDate(object date)
        {
            DateTime d = (DateTime)date;
            string[] days = { "أحد", "إثنين", "ثلاثاء", "أربعاء", "خميس", "جمعة", "سبت" };
            string[] months = { "يناير","فبراير","مارس","أبريل","مايو","يونيو",
                                "يوليو","أغسطس","سبتمبر","أكتوبر","نوفمبر","ديسمبر" };
            return string.Format("{0} {1} {2} {3}",
                                days[(int)d.DayOfWeek],
                                d.Day,
                                months[d.Month - 1],
                                d.Year);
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