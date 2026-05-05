using System;
using System.Data;
using System.Globalization;
using System.Web.UI.WebControls;

namespace SalonBook
{
    public partial class ChooseTime : System.Web.UI.Page
    {
        private int salonId = 0;
        private int serviceId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            // التحقق من تسجيل الدخول
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            // قراءة الـ IDs من الرابط
            int.TryParse(Request.QueryString["sid"], out salonId);
            int.TryParse(Request.QueryString["svc"], out serviceId);

            if (salonId == 0 || serviceId == 0)
            {
                Response.Redirect("Home.aspx");
                return;
            }

            // عرض اسم المستخدم
            lblUserName.Text = Session["UserName"].ToString();

            if (!IsPostBack)
            {
                LoadServiceInfo();
                LoadAvailableDates();
            }
        }

        private void LoadServiceInfo()
        {
            ServiceDAL dal = new ServiceDAL();
            DataRow service = dal.GetServiceById(serviceId);

            if (service == null)
            {
                Response.Redirect("Home.aspx");
                return;
            }

            lblServiceName.Text = service["ServiceName"].ToString();
            lblDuration.Text = service["Duration"].ToString();
            lblPrice.Text = decimal.Parse(service["Price"].ToString()).ToString("F2");
        }

        private void LoadAvailableDates()
        {
            TimeSlotDAL dal = new TimeSlotDAL();
            DataTable dt = dal.GetAvailableDates(salonId);

            if (dt.Rows.Count > 0)
            {
                rptDates.DataSource = dt;
                rptDates.DataBind();
                pnlNoDates.Visible = false;
            }
            else
            {
                rptDates.Visible = false;
                pnlNoDates.Visible = true;
            }
        }

        private void LoadTimesForDate(DateTime date)
        {
            TimeSlotDAL dal = new TimeSlotDAL();
            DataTable dt = dal.GetSlotsByDate(salonId, date);

            rptTimes.DataSource = dt;
            rptTimes.DataBind();
            pnlTimes.Visible = true;
        }

        // اختيار التاريخ
        protected void rptDates_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "SelectDate")
            {
                hdnSelectedDate.Value = e.CommandArgument.ToString();
                hdnSelectedSlot.Value = "";
                btnContinue.Enabled = false;

                DateTime date = DateTime.Parse(e.CommandArgument.ToString());
                LoadTimesForDate(date);
                LoadAvailableDates();
            }
        }

        // اختيار الوقت
        protected void rptTimes_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "SelectTime")
            {
                hdnSelectedSlot.Value = e.CommandArgument.ToString();
                btnContinue.Enabled = true;

                // إعادة تحميل الأوقات لإظهار الاختيار
                if (!string.IsNullOrEmpty(hdnSelectedDate.Value))
                {
                    DateTime date = DateTime.Parse(hdnSelectedDate.Value);
                    LoadTimesForDate(date);
                }
            }
        }

        protected void btnContinue_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(hdnSelectedSlot.Value))
            {
                ShowError("الرجاء اختيار الوقت");
                return;
            }

            // الانتقال للدفع مع كل المعلومات
            string url = string.Format("Payment.aspx?sid={0}&svc={1}&slot={2}",
                                       salonId, serviceId, hdnSelectedSlot.Value);
            Response.Redirect(url);
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }

        // ========== Helpers لاستخدامها في الواجهة ==========

        public string GetDayName(object date)
        {
            DateTime d = (DateTime)date;
            string[] days = { "أحد", "إثنين", "ثلاثاء", "أربعاء", "خميس", "جمعة", "سبت" };
            return days[(int)d.DayOfWeek];
        }

        public string GetMonthName(object date)
        {
            DateTime d = (DateTime)date;
            string[] months = { "يناير","فبراير","مارس","أبريل","مايو","يونيو",
                                "يوليو","أغسطس","سبتمبر","أكتوبر","نوفمبر","ديسمبر" };
            return months[d.Month - 1];
        }

        public string GetDateClass(object date)
        {
            string dateStr = ((DateTime)date).ToString("yyyy-MM-dd");
            return hdnSelectedDate.Value == dateStr ? "date-card selected" : "date-card";
        }

        public string GetTimeClass(object slotId, object isBooked)
        {
            if ((bool)isBooked) return "time-slot booked";
            return hdnSelectedSlot.Value == slotId.ToString() ? "time-slot selected" : "time-slot";
        }

        public string FormatTime(object time)
        {
            TimeSpan t = (TimeSpan)time;
            DateTime dt = DateTime.Today.Add(t);
            return dt.ToString("h:mm tt", new CultureInfo("ar-SA"));
        }

        private void ShowError(string msg)
        {
            lblError.Text = msg;
            lblError.Visible = true;
        }
    }
}