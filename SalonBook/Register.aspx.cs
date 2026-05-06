using System;
using System.Data.SqlClient;

namespace SalonBook
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // لو المستخدم مسجل دخول، وجّهه للرئيسية
            if (Session["UserID"] != null)
                Response.Redirect("Home.aspx");
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // ١. أخذ القيم من النموذج
            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string password = txtPassword.Text.Trim();
            string role = hdnRole.Value;

            // ٢. التحقق من البيانات الأساسية
            if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(email) ||
                string.IsNullOrEmpty(phone) || string.IsNullOrEmpty(password))
            {
                ShowError("الرجاء تعبئة جميع الحقول");
                return;
            }

            // ٣. لو صاحب صالون — تحقق من بيانات الصالون
            string salonName = "", salonLocation = "", salonDesc = "";
            if (role == "Owner")
            {
                salonName = txtSalonName.Text.Trim();
                salonLocation = txtSalonLocation.Text.Trim();
                salonDesc = txtSalonDesc.Text.Trim();

                if (string.IsNullOrEmpty(salonName) || string.IsNullOrEmpty(salonLocation))
                {
                    ShowError("الرجاء تعبئة بيانات الصالون (الاسم والموقع)");
                    return;
                }
            }

            // ٤. التحقق من تكرار الإيميل
            UserDAL dal = new UserDAL();
            if (dal.EmailExists(email))
            {
                ShowError("هذا البريد الإلكتروني مسجّل مسبقاً");
                return;
            }

            // ٥. حفظ المستخدم
            try
            {
                int newUserId = dal.Register(fullName, email, phone, password, role);

                if (newUserId > 0)
                {
                    // ⭐ لو صاحب صالون → أنشئ صالون + مواعيد تلقائية
                    if (role == "Owner")
                    {
                        SalonDAL salonDal = new SalonDAL();
                        int newSalonId = salonDal.AddSalon(newUserId, salonName,
                                                          salonLocation, salonDesc,
                                                          "images/salon1.jpg");

                        // إنشاء مواعيد افتراضية للصالون الجديد (٥ أيام × ٩ أوقات)
                        if (newSalonId > 0)
                        {
                            CreateInitialTimeSlots(newSalonId);
                        }
                    }

                    // حفظ معلومات الجلسة
                    Session["UserID"] = newUserId;
                    Session["UserName"] = fullName;
                    Session["UserRole"] = role;

                    // التوجيه حسب الدور
                    if (role == "Owner")
                        Response.Redirect("Owner/Dashboard.aspx");
                    else
                        Response.Redirect("Home.aspx");
                }
                else
                {
                    ShowError("حدث خطأ في التسجيل، حاول مرة أخرى");
                }
            }
            catch (Exception ex)
            {
                ShowError("خطأ: " + ex.Message);
            }
        }

        // ⭐ إنشاء مواعيد افتراضية للصالون الجديد
        private void CreateInitialTimeSlots(int salonId)
        {
            try
            {
                // ٩ أوقات يومياً من 9 صباحاً حتى 5 مساءً
                string[] times = { "09:00:00", "10:00:00", "11:00:00", "12:00:00",
                                   "13:00:00", "14:00:00", "15:00:00", "16:00:00", "17:00:00" };

                using (SqlConnection con = DBHelper.GetConnection())
                {
                    // ٥ أيام قادمة من الغد
                    for (int day = 1; day <= 5; day++)
                    {
                        DateTime date = DateTime.Today.AddDays(day);

                        foreach (string time in times)
                        {
                            string sql = @"INSERT INTO TimeSlots 
                                          (SalonID, SlotDate, SlotTime, IsBooked)
                                          VALUES (@SalonID, @Date, @Time, 0)";

                            using (SqlCommand cmd = new SqlCommand(sql, con))
                            {
                                cmd.Parameters.AddWithValue("@SalonID", salonId);
                                cmd.Parameters.AddWithValue("@Date", date);
                                cmd.Parameters.AddWithValue("@Time", TimeSpan.Parse(time));
                                cmd.ExecuteNonQuery();
                            }
                        }
                    }
                }
            }
            catch
            {
                // لو فشل إنشاء المواعيد، الصالون موجود — Owner يقدر يضيفهم لاحقاً
            }
        }

        private void ShowError(string message)
        {
            lblMsg.Text = message;
            lblMsg.Visible = true;
        }
    }
}