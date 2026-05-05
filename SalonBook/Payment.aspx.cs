using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


using System.Data;
using System.Globalization;

namespace SalonBook
{
    public partial class Payment : System.Web.UI.Page
    {
        private int salonId = 0;
        private int serviceId = 0;
        private int slotId = 0;
        private decimal price = 0;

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
            int.TryParse(Request.QueryString["slot"], out slotId);

            if (salonId == 0 || serviceId == 0 || slotId == 0)
            {
                Response.Redirect("Home.aspx");
                return;
            }

            lblUserName.Text = Session["UserName"].ToString();

            if (!IsPostBack)
            {
                LoadBookingSummary();
            }
        }

        private void LoadBookingSummary()
        {
            // الصالون
            SalonDAL salonDal = new SalonDAL();
            DataRow salon = salonDal.GetSalonById(salonId);
            if (salon != null)
                lblSalonName.Text = salon["SalonName"].ToString();

            // الخدمة
            ServiceDAL svcDal = new ServiceDAL();
            DataRow service = svcDal.GetServiceById(serviceId);
            if (service != null)
            {
                lblServiceName.Text = service["ServiceName"].ToString();
                price = decimal.Parse(service["Price"].ToString());
                lblTotal.Text = price.ToString("F2");
                ViewState["Price"] = price;
            }

            // الموعد
            TimeSlotDAL slotDal = new TimeSlotDAL();
            DataRow slot = slotDal.GetSlotById(slotId);
            if (slot != null)
            {
                DateTime slotDate = (DateTime)slot["SlotDate"];
                TimeSpan slotTime = (TimeSpan)slot["SlotTime"];

                lblDate.Text = slotDate.ToString("dddd dd MMMM yyyy",
                                                 new CultureInfo("ar-SA"));
                lblTime.Text = DateTime.Today.Add(slotTime)
                                       .ToString("h:mm tt", new CultureInfo("ar-SA"));
            }
        }

        protected void lnkCash_Click(object sender, EventArgs e)
        {
            hdnPaymentMethod.Value = "Cash";
            lnkCash.CssClass = "pay-card selected";
            lnkCard.CssClass = "pay-card";
            LoadBookingSummary();
        }

        protected void lnkCard_Click(object sender, EventArgs e)
        {
            hdnPaymentMethod.Value = "Card";
            lnkCard.CssClass = "pay-card selected";
            lnkCash.CssClass = "pay-card";
            LoadBookingSummary();
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            try
            {
                int userId = (int)Session["UserID"];
                decimal totalPrice = (decimal)ViewState["Price"];
                string paymentMethod = hdnPaymentMethod.Value;

                // ١. إنشاء الحجز
                ReservationDAL resDal = new ReservationDAL();
                int reservationId = resDal.CreateReservation(
                    userId, salonId, serviceId, slotId, totalPrice);

                if (reservationId <= 0)
                {
                    ShowError("لم يتم إنشاء الحجز، حاول مرة أخرى");
                    return;
                }

                // ٢. تحديث الـ Slot ليصبح محجوز
                TimeSlotDAL slotDal = new TimeSlotDAL();
                slotDal.BookSlot(slotId);

                // ٣. حفظ عملية الدفع
                PaymentDAL payDal = new PaymentDAL();
                string status = paymentMethod == "Card" ? "Paid" : "Unpaid";
                payDal.AddPayment(reservationId, paymentMethod, status, totalPrice);

                // ٤. التوجيه لصفحة المواعيد
                Response.Redirect("Reservation.aspx?success=1");
            }
            catch (Exception ex)
            {
                ShowError("خطأ: " + ex.Message);
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }

        private void ShowError(string msg)
        {
            lblError.Text = msg;
            lblError.Visible = true;
        }
    }
}